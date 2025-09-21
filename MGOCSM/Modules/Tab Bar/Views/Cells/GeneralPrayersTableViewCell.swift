//
//  GeneralPrayersTableViewCell.swift
//  MGOCSM
//
//  Created by Ai on 01/05/25.
//

import UIKit

class GeneralPrayersTableViewCell: UITableViewCell {
    
    @IBOutlet weak var prayerContainerView: UIView!
    @IBOutlet weak var prayerLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        prayerContainerView.layer.cornerRadius = 14
        prayerContainerView.layer.shadowColor = UIColor.black.cgColor
        prayerContainerView.layer.shadowOffset = CGSize(width: 0, height: 2)
        prayerContainerView.layer.shadowRadius = 4
        prayerContainerView.layer.shadowOpacity = 0.2
        prayerContainerView.layer.masksToBounds = false
        prayerLabel.font = AppFonts.font(weight: .extrabold, size: 18)
    }
}
