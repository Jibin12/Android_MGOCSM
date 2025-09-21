//
//  SermonsViewController.swift
//  MGOCSM
//
//  Created by Ai on 06/04/25.
//

import UIKit

class SermonsViewController: UIViewController {
    
    @IBOutlet weak var navbar: NavBar!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
    }
    
    private func initialSetup() {
//        applyGradientToNavBar()
//        self.navigationController?.isNavigationBarHidden = true
//        navbar.setupNavBar(model: NavBarModel(isLeftBtnHidden: false, centerTitleBtnHidden: false, screen: .sermons))
//        navbar.onTapleftBtn = { [weak self] in
//            self?.navigationController?.popViewController(animated: true)
//        }
    }

}
