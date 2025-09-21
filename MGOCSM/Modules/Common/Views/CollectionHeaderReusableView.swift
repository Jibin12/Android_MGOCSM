//
//  CollectionHeaderReusableView.swift
//  MGOCSM
//
//  Created by Ai on 23/03/25.
//

import UIKit

final class CollectionHeaderReusableView: UICollectionReusableView {

    @IBOutlet weak var labelHeaderTitle: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
    }
    
    func setup(item: String) {
        labelHeaderTitle.font = AppFonts.font(weight: .extrabold, size: 18)
        labelHeaderTitle.text = item
    }
}
