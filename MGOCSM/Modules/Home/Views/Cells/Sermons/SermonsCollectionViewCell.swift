//
//  SermonsCollectionViewCell.swift
//  MGOCSM
//
//  Created by Ai on 22/03/25.
//

import UIKit

class SermonsCollectionViewCell: UICollectionViewCell {

    @IBOutlet weak var sermonsImg: UIImageView!
    @IBOutlet weak var topLabel: UILabel!
    @IBOutlet weak var bottomLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    func configure(with item: FeaturedItem) {
        topLabel.text = item.title
        sermonsImg.image = UIImage(named: item.imageName)
    }

}
