//
//  FAQViewController.swift
//  MGOCSM
//
//  Created by Ai on 03/05/25.
//

import UIKit

class FAQViewController: UIViewController {
    
    @IBOutlet weak var FAQTableView: UITableView!
    @IBOutlet weak var sourceLabel: UILabel!
    let viewModel = JSONViewModel()
    var FAQDetails = [FAQModel]()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "FAQs"
        applyGradientToNavBar()
        navigationController?.navigationBar.tintColor = .white
        navigationController?.navigationBar.prefersLargeTitles = false
        FAQTableView.delegate = self
        FAQTableView.dataSource = self
        FAQTableView.register(UINib(nibName: "GeneralPrayersTableViewCell", bundle: nil), forCellReuseIdentifier: "GeneralPrayersTableViewCell")
        sourceLabel.font = AppFonts.font(weight: .regular, size: 16)
        
        viewModel.readJSONDecoderFile(fileName: "faq", modelType: FAQList.self) { result in
            switch result {
            case .success(let data):
                self.sourceLabel.text = "Source: \(data.source ?? "")"
                self.FAQDetails = data.faq ?? []
            case .failure(let error):
                print(error.localizedDescription)
            }
        }
    }
}

extension FAQViewController: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.FAQDetails.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "GeneralPrayersTableViewCell") as! GeneralPrayersTableViewCell
        
        cell.prayerLabel.text = self.FAQDetails[indexPath.row].title?.capitalized
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        if self.FAQDetails[indexPath.row].sections?.count ?? 1 > 1 {
            
            let vc = UIStoryboard(name: "PrayerDetails", bundle: nil).instantiateViewController(withIdentifier: "FAQDetailsViewController") as! FAQDetailsViewController
            vc.index = indexPath.row
            self.present(vc, animated: true)
            
        } else {
            let vc = UIStoryboard(name: "PrayerDetails", bundle: nil).instantiateViewController(withIdentifier: "PrayerDetailsViewController") as! PrayerDetailsViewController
            vc.prayerTitle = self.FAQDetails[indexPath.row].title?.uppercased() ?? ""
            vc.prayers = (self.FAQDetails[indexPath.row].sections?.first?.points?.first ?? "") + "\n\n\(self.FAQDetails[indexPath.row].sections?.first?.references?.first ?? "")"
            self.present(vc, animated: true)
        }
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
}
