//
//  LiturgyCollectionViewCell.swift
//  MGOCSM
//
//  Created by Ai on 22/03/25.
//

import UIKit

class LiturgyCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var containerView: GradientView!
    @IBOutlet weak var topFadedView: UIView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var sermonImg: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        containerView.applyCornerRadius(radius: 12)
        containerView.applyRoundedShadow()
        contentView.applyCornerRadius(radius: 12)
        sermonImg.applyCornerRadius(radius: 12)
        self.applyRoundedShadow()
        nameLabel.textColor = .white
        nameLabel.font = AppFonts.font(weight: .extrabold, size: 18)
        topFadedView.backgroundColor = .black.withAlphaComponent(0.4)
    }

}
