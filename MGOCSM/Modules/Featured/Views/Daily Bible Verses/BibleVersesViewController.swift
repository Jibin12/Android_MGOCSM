//
//  BibleVersesViewController.swift
//  MGOCSM
//
//  Created by Ai on 06/04/25.
//

import UIKit

class BibleVersesViewController: UIViewController {
    
    @IBOutlet weak var versesImage: UIImageView!
    @IBOutlet weak var chapterLabel: UILabel!
    @IBOutlet weak var versesTextView: UITextView!
    
    var chapterText = ""
    var verseText = ""
    var verseImg = UIImage()
    var isVersesImgHidden: Bool = true
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
    }
    
    private func initialSetup() {
        title = "Bible Verses"
        navigationController?.navigationBar.tintColor = .white
        setupUI()
        chapterLabel.text = chapterText
        versesTextView.text = verseText
        versesImage.isHidden = !isVersesImgHidden
        versesImage.image = !versesImage.isHidden ? verseImg : nil
    }
    
    private func setupUI() {
        chapterLabel.font = AppFonts.font(weight: .extrabold, size: 20)
        chapterLabel.textColor = UIColor(hex: "#c96d69")
        versesTextView.font = AppFonts.font(weight: .regular, size: 18)
    }
}
