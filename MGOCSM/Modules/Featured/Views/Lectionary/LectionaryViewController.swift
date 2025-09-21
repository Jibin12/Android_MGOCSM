//
//  LectionaryViewController.swift
//  MGOCSM
//
//  Created by Ai on 09/04/25.
//

import UIKit

class LectionaryViewController: UIViewController {
    
    @IBOutlet weak var dateTF: UITextField!
    @IBOutlet weak var lectionaryTableView: UITableView!
    @IBOutlet weak var btnContainer: GradientView!
    @IBOutlet weak var getReadingsBtn: UIButton!
    @IBOutlet weak var noLectionaryLabel: UILabel!
    let viewModel = JSONViewModel()
    var lectionary = [LectionaryModel]()
    var dict = [String: [LectionaryModel]]()
    var dictArr = [[String : [LectionaryModel]]]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
    }
    
    private func initialSetup() {
        title = "Lectionary"
        setupUI()
        lectionaryTableView.delegate = self
        lectionaryTableView.dataSource = self
        lectionaryTableView.register(UINib(nibName: "LectionaryTableViewCell", bundle: nil), forCellReuseIdentifier: "LectionaryTableViewCell")
        createDatePicker()
        self.reloadData()
    }
    
    private func setupUI() {
        applyGradientToNavBar()
        navigationController?.navigationBar.tintColor = .white
        getReadingsBtn.titleLabel?.font = AppFonts.font(weight: .bold, size: 18)
        dateTF.font = AppFonts.font(weight: .regular, size: 16)
        btnContainer.applyCornerRadius(radius: 12)
        btnContainer.applyRoundedShadow()
        noLectionaryLabel.font = AppFonts.font(weight: .extrabold, size: 18)
    }
    
    private func createDatePicker() {
        let datePicker = UIDatePicker()
        datePicker.datePickerMode = .date
        datePicker.addTarget(self, action: #selector(dateChange(_:)), for: .valueChanged)
        datePicker.frame.size = CGSize(width: 0, height: 100)
        datePicker.preferredDatePickerStyle = .wheels
        datePicker.maximumDate = Date()
        dateTF.inputView = datePicker
        dateTF.text = formatDate(date: Date()) // today's date
        
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: self, action: #selector(dismissPicker))
        toolbar.setItems([doneButton], animated: true)
        
        dateTF.inputAccessoryView = toolbar
    }
    
    @IBAction func onTapGetReadings(_ sender: UIButton) {
        self.reloadData()
    }
    
    @objc func dateChange(_ sender: UIDatePicker) {
        dateTF.text = formatDate(date: sender.date)
    }
    
    @objc func dismissPicker() {
        dateTF.resignFirstResponder()
    }
}

extension LectionaryViewController {
    func formatDate(date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd/MM/yyyy"
        return formatter.string(from: date)
    }
}

extension LectionaryViewController {
    func reloadData() {
        viewModel.readJSONDecoderFile(fileName: "lectionary2025", modelType: [LectionaryModel].self) { result in
            switch result {
            case .success(let data):
                self.lectionary = data
                self.removeAll()
                for detail in self.lectionary {
                    if self.dateTF.text! == detail.date {
                        self.dict = [detail.order!: [detail]]
                        self.dictArr.append(self.dict)
                    }
                }
                
                self.lectionaryTableView.reloadData()
                self.dictArr = self.dictArr.sorted {
                    guard
                        let key1 = $0.keys.first, let order1 = Int(key1),
                        let key2 = $1.keys.first, let order2 = Int(key2)
                    else { return false }
                    return order1 < order2
                }
                if self.dictArr.isEmpty {
                    self.noLectionaryLabel.isHidden = false
                    self.lectionaryTableView.isHidden = true
                    return
                }
                self.noLectionaryLabel.isHidden = true
                self.lectionaryTableView.isHidden = false
            case .failure(let error):
                print(error)
            }
        }
    }
    
    func removeAll() {
        self.dictArr.removeAll()
    }
}

extension LectionaryViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return dictArr.isEmpty ? 0 : dictArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "LectionaryTableViewCell") as! LectionaryTableViewCell
        cell.titleLabel.text = dictArr[indexPath.row].values.first?.first?.title ?? ""
        cell.chapterLabel.text = dictArr[indexPath.row].values.first?.first?.verse ?? ""
        let text = dictArr[indexPath.row].values.first?.first?.reading ?? ""
        cell.readingLabel.text = cell.setText(text: text)
        cell.timeOfDayLabel.text = dictArr[indexPath.row].values.first?.first?.timeofday ?? ""
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        guard let cell = tableView.cellForRow(at: indexPath) as? LectionaryTableViewCell else { return }
        let vc = UIStoryboard(name: "BibleVerses", bundle: nil).instantiateViewController(withIdentifier: "BibleVersesViewController") as! BibleVersesViewController
        vc.isVersesImgHidden = false
        vc.chapterText = dictArr[indexPath.row].values.first?.first?.verse ?? ""
        let text = dictArr[indexPath.row].values.first?.first?.reading ?? ""
        vc.verseText = cell.setText(text: text)
        self.present(vc, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 250
    }
}
