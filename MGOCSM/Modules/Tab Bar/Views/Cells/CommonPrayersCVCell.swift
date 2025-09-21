//
//  CollectionCellReusableView.swift
//  MGOCSM
//
//  Created by Ai on 10/08/25.
//

import UIKit

class CommonPrayersCVCell: UICollectionViewCell {
    
    @IBOutlet weak var containerView: GradientView!
    @IBOutlet weak var topFadedView: UIView!
    @IBOutlet weak var cellImg: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var subtitleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.applyCornerRadius(radius: 24)
        self.applyRoundedShadow()
        containerView.applyCornerRadius(radius: 24)
        topFadedView.applyCornerRadius(radius: 24)
        titleLabel.font = AppFonts.font(weight: .extrabold, size: 18)
        subtitleLabel.font = AppFonts.font(weight: .regular, size: 18)
        titleLabel.textColor = .white
        subtitleLabel.textColor = .white
        topFadedView.backgroundColor = .black.withAlphaComponent(0.5)
    }
    
}
