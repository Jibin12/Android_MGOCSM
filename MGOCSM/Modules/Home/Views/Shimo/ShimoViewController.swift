//
//  ShimoViewController.swift
//  MGOCSM
//
//  Created by Ai on 03/08/25.
//

import UIKit

class ShimoViewController: UIViewController {
    
    @IBOutlet weak var shimoTableView: UITableView!
    let viewModel = JSONViewModel()
    var shimoPrayers: [ShhimoModel]?
    var isSecondScreen: Bool = false
    var isThirdScreen: Bool = false
    var shimoPrayerDict: [[String: String]]? = []
    var titleText = ""
    var screenTitle = ""
    var jsonFileName = "Sheshimo"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
    }
    
    private func initialSetup() {
        if jsonFileName == "Sheshimo" {
            title = "Sheshimo Namaskaram"
        } else {
            title = screenTitle
        }
        navigationController?.navigationBar.titleTextAttributes = [
            .font: AppFonts.font(weight: .extrabold, size: 18)
        ]
        navigationController?.navigationBar.tintColor = .white
        navigationItem.rightBarButtonItem = UIBarButtonItem(title: "Now", style: .plain, target: self, action: #selector(nowTapped))
        if isSecondScreen {
            navigationItem.setRightBarButton(nil, animated: true)
        }
        shimoTableView.register(UINib(nibName: "ShimoTableViewCell", bundle: nil), forCellReuseIdentifier: "ShimoTableViewCell")
        shimoTableView.delegate = self
        shimoTableView.dataSource = self
        getJsonData()
    }
    
    private func getJsonData() {
        viewModel.readJSONDecoderFile(fileName: jsonFileName, modelType: [ShhimoModel].self) { result in
            switch result {
            case .success(let data):
                self.shimoPrayers = data
                for shimoPrayer in self.shimoPrayers ?? [] {
                    if self.titleText == shimoPrayer.heading ?? "" {
                        self.shimoPrayerDict = []
                        for prayer in shimoPrayer.prayers ?? [] {
                            self.shimoPrayerDict?.append([prayer.title ?? "" : prayer.prayer ?? ""])
                        }
                        break
                    }
                }
            case .failure(let error):
                print(error)
            }
        }
    }
    
    @objc func nowTapped() {
        // open current locale time prayer
        let now = Date()
        let formatter = DateFormatter()
        formatter.timeZone = TimeZone.current
        formatter.dateFormat = "h a"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        // get current time into Date
        let currFormatter = DateFormatter()
        currFormatter.timeZone = TimeZone(identifier: "Asia/Kolkata")
        currFormatter.dateFormat = "yyyy-MM-dd HH"
        let currDateTime = currFormatter.string(from: now)//2025-09-20 17
        // make it to AM, PM
        let calendar = Calendar.current
        let weekdayIndex = calendar.component(.weekday, from: now) - 1
        let weekday = "Monday"
        self.titleText = weekday
        getJsonData()
        
        var timeArr = [(dateString: String, originalTimeStr: String)]()
        for (key) in shimoPrayerDict ?? [] {
            var jsonTimeStr = key.keys.first?.components(separatedBy: "@").last ?? ""
            // Normalize special strings
            if jsonTimeStr.lowercased().contains("noon") {
                jsonTimeStr = "12 PM"
            }
            var dateFromTimeStr = ""
            if let dateFromTime = formatter.date(from: jsonTimeStr) {
                dateFromTimeStr = formatter.string(from: dateFromTime)
            }
            guard let timeDate = formatter.date(from: dateFromTimeStr) else {
                fatalError("Invalid time string")
            }
            
            let components = calendar.dateComponents([.hour, .minute], from: timeDate)
            var todayComponents = calendar.dateComponents([.year, .month, .day], from: now)
            todayComponents.hour = components.hour
            todayComponents.minute = components.minute
            
            guard var finalDate = calendar.date(from: todayComponents) else {
                fatalError("Could not create final date")
            }
            if jsonTimeStr == "12 AM" {
                // next day
                finalDate = calendar.date(byAdding: .day, value: 1, to: finalDate)!
            }
            let outputFormatter = DateFormatter()
            outputFormatter.locale = Locale(identifier: "en_US_POSIX")
            outputFormatter.dateFormat = "yyyy-MM-dd HH"
            outputFormatter.timeZone = TimeZone(identifier: "Asia/Kolkata")
            
            print(outputFormatter.string(from: finalDate))//2025-09-20 12:00:00
            timeArr.append((outputFormatter.string(from: finalDate), jsonTimeStr))
        }
        let getCorrectPrayer = checkIfTimeIsEqualToNow(timeArr: timeArr.sorted {$0.dateString < $1.dateString}, currDateTime: currDateTime)
        for shimoPrayer in self.shimoPrayers ?? [] {
            self.shimoPrayerDict = []
            for prayer in shimoPrayer.prayers ?? [] {
                if (prayer.title?.contains(getCorrectPrayer) ?? false) {
                    self.shimoPrayerDict?.append([prayer.title ?? "" : prayer.prayer ?? ""])
                    presentPrayerDetailsVC(index: 0)
                    break
                }
            }
        }
    }
    
    private func checkIfTimeIsEqualToNow(timeArr: [(dateString: String, originalTimeStr: String)], currDateTime: String) -> String {
        for tuple in timeArr {
            if currDateTime <= tuple.dateString {
                print(tuple.originalTimeStr)
                return tuple.originalTimeStr
            }
        }
        return ""
    }
    
    private func presentPrayerDetailsVC(index: Int) {
        let vc = UIStoryboard(name: "PrayerDetails", bundle: nil).instantiateViewController(withIdentifier: "PrayerDetailsViewController") as! PrayerDetailsViewController
        vc.prayerTitle = shimoPrayerDict?[index].keys.first ?? ""
        vc.prayers = shimoPrayerDict?[index].values.first ?? ""
        self.present(vc, animated: true)
    }
}

extension ShimoViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if isSecondScreen {
            return shimoPrayerDict?.count ?? 0
        } else {
            return shimoPrayers!.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: "ShimoTableViewCell", for: indexPath) as? ShimoTableViewCell else { return UITableViewCell() }
        if isSecondScreen {
            cell.prefaceLabel.text = shimoPrayerDict?[indexPath.row].keys.first ?? ""
        } else {
            cell.prefaceLabel.text = shimoPrayers?[indexPath.row].heading ?? ""
        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let vc = UIStoryboard(name: "Shimo", bundle: nil).instantiateViewController(identifier: "ShimoViewController") as! ShimoViewController
        
        if isSecondScreen && isThirdScreen {
            presentPrayerDetailsVC(index: indexPath.row)
        } else {
            vc.isSecondScreen = true
            vc.titleText = shimoPrayers?[indexPath.row].heading ?? ""
            if jsonFileName == "Sheshimo" {
                if vc.titleText == "Shhimo Preface" {
                    let vc = UIStoryboard(name: "PrayerDetails", bundle: nil).instantiateViewController(withIdentifier: "PrayerDetailsViewController") as! PrayerDetailsViewController
                    vc.prayerTitle = shimoPrayers?[indexPath.row].prayers?.first?.title ?? ""
                    vc.prayers = shimoPrayers?[indexPath.row].prayers?.first?.prayer ?? ""
                    self.present(vc, animated: true)
                } else {
                    vc.isThirdScreen = true
                    navigationController?.pushViewController(vc, animated: true)
                }
            } else {
                presentPrayerDetailsVC(index: indexPath.row)
            }
        }
    }
}

