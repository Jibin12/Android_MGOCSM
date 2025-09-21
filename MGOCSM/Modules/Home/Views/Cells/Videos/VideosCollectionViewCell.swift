//
//  VideosCollectionViewCell.swift
//  MGOCSM
//
//  Created by Ai on 22/03/25.
//

import UIKit

class VideosCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var topFadedView: UIView!
    @IBOutlet weak var nameLabel: UILabel!
    @IBOutlet weak var sermonImg: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        self.contentView.applyCornerRadius(radius: 12)
        self.applyRoundedShadow()
        nameLabel.font = AppFonts.font(weight: .extrabold, size: 18)
        nameLabel.textColor = .white
        topFadedView.backgroundColor = .black.withAlphaComponent(0.4)
    }
}
