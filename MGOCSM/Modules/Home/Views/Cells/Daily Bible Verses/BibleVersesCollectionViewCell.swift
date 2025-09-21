//
//  BibleVersesCollectionViewCell.swift
//  MGOCSM
//
//  Created by Ai on 22/03/25.
//

import UIKit

class BibleVersesCollectionViewCell: UICollectionViewCell {
    
    @IBOutlet weak var bibleVersesContainer: UIView!
    @IBOutlet weak var shareBtnContainer: UIView!
    @IBOutlet weak var shareImg: UIImageView!
    @IBOutlet weak var verseOfDayLbl: UILabel!
    @IBOutlet weak var chapterLabel: UILabel!
    @IBOutlet weak var bibleVerseLabel: UILabel!
    let viewModel = JSONViewModel()
    var isRandomValGenerated: Bool = false
    var shareBtnTappedInCell: (() -> Void)?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        initialSetup()
    }
    
    private func initialSetup() {
        setupUI()
        viewModel.readJSONDecoderFile(fileName: "dailyBibleVerse", modelType: [BibleVersesModel].self) { result in
            switch result {
            case .success(let data):
                var randomVal = Int.random(in: 0...data.count-1)
                let previousSavedDate = UserDefaults.standard.object(forKey: "previousDate") as? Date ?? Date()
                
                if !Calendar.current.isDateInToday(previousSavedDate) {
                    UserDefaults.standard.removeObject(forKey: "previousDate")
                    UserDefaults.standard.removeObject(forKey: "savedRandomValue")
                    UserDefaults.standard.removeObject(forKey: "randomValueGenerated")
                }
                
                if !UserDefaults.standard.bool(forKey: "randomValueGenerated") {
                    randomVal = Int.random(in: 0...data.count-1)
                    self.isRandomValGenerated = true
                    UserDefaults.standard.set(randomVal, forKey: "savedRandomValue")
                    UserDefaults.standard.set(self.isRandomValGenerated, forKey: "randomValueGenerated")
                }
                
                if UserDefaults.standard.bool(forKey: "randomValueGenerated") {
                    randomVal = UserDefaults.standard.integer(forKey: "savedRandomValue")
                    self.chapterLabel.text = "\(data[randomVal].chapter ?? "")"
                    self.bibleVerseLabel.text = data[randomVal].verses ?? ""
                }
            case .failure(let error):
                print(error.localizedDescription)
            }
        }
    }
    
    private func setupUI() {
        self.contentView.applyCornerRadius(radius: 12)
        self.applyRoundedShadow()
        verseOfDayLbl.font = AppFonts.font(weight: .extrabold, size: 18)
        chapterLabel.font = AppFonts.font(weight: .bold, size: 18)
        bibleVerseLabel.font = AppFonts.font(weight: .medium, size: 16)
        shareBtnContainer.layer.cornerRadius = 12
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(shareBtnTapped))
        shareImg.addGestureRecognizer(tapGesture)
    }
    
    @objc func shareBtnTapped() {
        shareBtnTappedInCell?()
    }
    
}
