//
//  ShimoTableViewCell.swift
//  MGOCSM
//
//  Created by Ai on 04/08/25.
//

import UIKit

class ShimoTableViewCell: UITableViewCell {
    
    @IBOutlet weak var dataContainer: UIView!
    @IBOutlet weak var prefaceLabel: UILabel!
    @IBOutlet weak var accessoryBtn: UIButton!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        dataContainer.applyCornerRadius(radius: 16)
        prefaceLabel.font = AppFonts.font(weight: .extrabold, size: 18)
    }
    
    @IBAction func accessoryBtnTapped(_ sender: Any) {
    }
}
