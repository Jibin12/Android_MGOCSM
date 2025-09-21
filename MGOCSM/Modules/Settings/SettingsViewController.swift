//
//  SettingsViewController.swift
//  MGOCSM
//
//  Created by Ai on 08/04/25.
//

import UIKit

class SettingsViewController: UIViewController {
    
    @IBOutlet weak var tableView: UITableView!
    var viewModel: SettingsViewData?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
    }
    
    private func initialSetup() {
        title = "More"
        applyGradientToNavBar()
        tableView.register(UINib(nibName: "SettingsTableViewCell", bundle: nil), forCellReuseIdentifier: "SettingsTableViewCell")
        tableView.delegate = self
        tableView.dataSource = self
        viewModel = SettingsViewData()
        viewModel =  SettingsViewData(rows: [.contactUs, .counsellingCell, .register])
        tableView.reloadData()
    }

}

extension SettingsViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return self.viewModel?.rows.count ?? 0
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "SettingsTableViewCell", for: indexPath) as! SettingsTableViewCell
        switch viewModel?.rows[indexPath.row].self {
        case .contactUs:
            cell.titleImage.image = UIImage(systemName: "phone.fill")
        case .counsellingCell:
            cell.titleImage.image = UIImage(systemName: "person.line.dotted.person.fill")
        case .register:
            cell.titleImage.image = UIImage(systemName: "pencil.and.list.clipboard")
        
        case .none:
            print("None")
        }
        cell.label.text = self.viewModel?.rows[indexPath.row].rawValue
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
        
        switch viewModel?.rows[indexPath.row].self {
        case .contactUs:
            let vc = UIStoryboard(name: "Contact Us", bundle: nil).instantiateViewController(withIdentifier: "ContactUsViewController") as! ContactUsViewController
            self.navigationController?.pushViewController(vc, animated: true)
            
        case .counsellingCell:
            let vc = UIStoryboard(name: "Counselling Cell", bundle: nil).instantiateViewController(withIdentifier: "CounsellingViewController") as! CounsellingViewController
            self.navigationController?.pushViewController(vc, animated: true)
            
        case .register:
            // registration link
            let vc = UIStoryboard(name: "Videos", bundle: nil).instantiateViewController(withIdentifier: "VideosViewController") as! VideosViewController
            vc.isRegisterFlow = true
            vc.loadUrl = "https://docs.google.com/forms/d/e/1FAIpQLScw1v-IVfd983Kun8c4ksH6Xsf4fSuLWdWPmFhbwFEeMp5RcQ/viewform"
            self.navigationController?.pushViewController(vc, animated: true)
        
        case .none:
            print("None")
        }
    }
}
