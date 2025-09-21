//
//  LectionaryTableViewCell.swift
//  MGOCSM
//
//  Created by Ai on 04/05/25.
//

import UIKit

class LectionaryTableViewCell: UITableViewCell {
    
    @IBOutlet weak var containerView: UIView!
    @IBOutlet weak var titleLabel: UILabel!
    @IBOutlet weak var timeOfDayLabel: UILabel!
    @IBOutlet weak var chapterLabel: UILabel!
    @IBOutlet weak var readingLabel: UILabel!
    @IBOutlet weak var moreChapterLbl: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        containerView.applyCornerRadius(radius: 12)
        containerView.applyRoundedShadow()
        timeOfDayLabel.font = AppFonts.font(weight: .bold, size: 18)
        titleLabel.font = AppFonts.font(weight: .medium, size: 16)
        chapterLabel.font = AppFonts.font(weight: .bold, size: 16)
        readingLabel.font = AppFonts.font(weight: .medium, size: 16)
        moreChapterLbl.font = AppFonts.font(weight: .medium, size: 16)
    }
    
    func setText(text: String) -> String {
        let newText = text.replacingOccurrences(of: "<b>", with: " ")
        let readingText = newText.replacingOccurrences(of: "</b>", with: " ")
        return readingText
    }
}
