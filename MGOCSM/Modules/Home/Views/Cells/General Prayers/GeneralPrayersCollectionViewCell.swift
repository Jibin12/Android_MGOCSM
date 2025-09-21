//
//  GeneralPrayersCollectionViewCell.swift
//  MGOCSM
//
//  Created by Ai on 22/03/25.
//

import UIKit

class GeneralPrayersCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var backgroundGradientView: GradientView!
    @IBOutlet weak var topFadedView: UIView!
    @IBOutlet weak var sermonImg: UIImageView!
    @IBOutlet weak var nameLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setupUI()
    }
    
    private func setupUI() {
        self.contentView.applyCornerRadius(radius: 12)
        self.applyRoundedShadow()
        nameLabel.textColor = .white
        nameLabel.font = AppFonts.font(weight: .extrabold, size: 18)
        topFadedView.backgroundColor = .black.withAlphaComponent(0.4)
    }

}
