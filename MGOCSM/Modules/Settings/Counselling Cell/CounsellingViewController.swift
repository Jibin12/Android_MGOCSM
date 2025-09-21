//
//  CounsellingViewController.swift
//  MGOCSM
//
//  Created by Ai on 09/05/25.
//

import UIKit

class CounsellingViewController: UIViewController {
    
    @IBOutlet weak var dialNowBtn: UIButton!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Counselling Cell"
        applyGradientToNavBar()
        navigationController?.navigationBar.tintColor = .white
        dialNowBtn.layer.cornerRadius = 8
    }
    
    @IBAction func onTapDialBtn(_ sender: Any) {
        if let url = URL(string: "tel://9989857192"), UIApplication.shared.canOpenURL(url) {
            UIApplication.shared.open(url)
        }
    }
    

}
