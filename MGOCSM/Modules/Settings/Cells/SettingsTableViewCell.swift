//
//  SettingsTableViewCell.swift
//  MGOCSM
//
//  Created by Ai on 09/05/25.
//

import UIKit

class SettingsTableViewCell: UITableViewCell {
    
    @IBOutlet weak var titleImage: UIImageView!
    @IBOutlet weak var label: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        label.font = AppFonts.font(weight: .medium, size: 18)
        titleImage.tintColor = .black
    }
    
}
