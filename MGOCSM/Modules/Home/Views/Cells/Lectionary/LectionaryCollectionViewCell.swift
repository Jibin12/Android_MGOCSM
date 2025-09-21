//
//  LectionaryCollectionViewCell.swift
//  MGOCSM
//
//  Created by Ai on 22/03/25.
//

import UIKit

class LectionaryCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var topContainerView: UIView!
    @IBOutlet weak var sermonImg: UIImageView!
    @IBOutlet weak var topLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.contentView.applyCornerRadius(radius: 12)
        self.applyRoundedShadow()
        topContainerView.backgroundColor = .black.withAlphaComponent(0.4)
        topLabel.font = AppFonts.font(weight: .extrabold, size: 18)
        topLabel.textColor = .white
    }
}
