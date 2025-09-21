//
//  PrayerDetailsViewController.swift
//  MGOCSM
//
//  Created by Ai on 02/05/25.
//

import UIKit

class PrayerDetailsViewController: UIViewController {
    
    @IBOutlet weak var prayersTextView: UITextView!
    @IBOutlet weak var prayersTitleLabel: UILabel!
    var prayerTitle = ""
    var prayers = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
    }
    
    func initialSetup() {
        prayersTitleLabel.font = AppFonts.font(weight: .extrabold, size: 18)
        prayersTextView.font = AppFonts.font(weight: .regular, size: 18)
        prayersTitleLabel.text = prayerTitle
        prayersTextView.text = prayers
    }
    
}
