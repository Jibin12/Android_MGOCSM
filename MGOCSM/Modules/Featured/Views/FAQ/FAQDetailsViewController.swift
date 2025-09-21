//
//  FAQDetailsViewController.swift
//  MGOCSM
//
//  Created by Ai on 04/05/25.
//

import UIKit

class FAQDetailsViewController: UIViewController {
    
    @IBOutlet weak var FAQSectionDetailTableView: UITableView!
    let viewModel = JSONViewModel()
    var FAQSections = [FAQData]()
    var FAQSectionsTitle = [String]()
    var FAQSectionsPoint = [String]()
    var FAQSectionsRef = [String]()
    var index = 0
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.navigationBar.tintColor = .white
        FAQSectionDetailTableView.delegate = self
        FAQSectionDetailTableView.dataSource = self
        FAQSectionDetailTableView.register(UINib(nibName: "GeneralPrayersTableViewCell", bundle: nil), forCellReuseIdentifier: "GeneralPrayersTableViewCell")
        
        viewModel.readJSONDecoderFile(fileName: "faq", modelType: FAQList.self) { result in
            switch result {
            case .success(let data):
                self.FAQSections = data.faq?[self.index].sections ?? []
                
            case .failure(let error):
                print(error.localizedDescription)
            }
        }
        
        for section in FAQSections {
            FAQSectionsTitle.append(section.heading ?? "")
            FAQSectionsPoint.append(section.points?.first ?? "")
            FAQSectionsRef.append(section.references?.first ?? "")
        }
    }
}

extension FAQDetailsViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return FAQSections.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "GeneralPrayersTableViewCell") as! GeneralPrayersTableViewCell
        
        cell.prayerLabel.text = FAQSections[indexPath.row].heading ?? ""
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        let vc = UIStoryboard(name: "PrayerDetails", bundle: nil).instantiateViewController(withIdentifier: "PrayerDetailsViewController") as! PrayerDetailsViewController
        vc.prayerTitle = self.FAQSectionsTitle[indexPath.row]
        vc.prayers = self.FAQSectionsPoint[indexPath.row] + "\n\n\(self.FAQSectionsRef[indexPath.row])"
        self.present(vc, animated: true)
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 70
    }
}
