//
//  NavBar.swift
//  MGOCSM
//
//  Created by Ai on 05/04/25.
//

import UIKit

struct NavBarModel {
    var isLeftBtnHidden: Bool = false
    var centerTitleBtnHidden: Bool = false
    var isRightBtnHidden: Bool = false
    var screen: Screen
}

enum Screen {
    case none
    case home
    case sermons
    case lectionary
    case bibleVerses
    case videos
    case settings
}

class NavBar: UIView {
    
    @IBOutlet weak var contentView: UIView!
    @IBOutlet weak var leftButton: UIButton!
    @IBOutlet weak var centerTitleLabel: UILabel!
    @IBOutlet weak var rightButton: UIButton!
    
    var controllerType: Screen = .none
    
    var onTapleftBtn: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        xibSetup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        xibSetup()
    }
    
    private func xibSetup() {
        Bundle.main.loadNibNamed("NavBar", owner: self, options: nil)
        addSubview(contentView)
        contentView.frame = self.bounds
        contentView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        centerTitleLabel.textColor = .white
    }
    
    func setupNavBar(model: NavBarModel) {
        leftButton.isHidden = model.isLeftBtnHidden
        rightButton.isHidden = model.isRightBtnHidden
        centerTitleLabel.isHidden = model.centerTitleBtnHidden
        setCenterTitle(model: model)
        setupButtons(model: model)
    }
    
    func setCenterTitle(model: NavBarModel) {
        controllerType = model.screen
        switch model.screen {
        case .none:
            centerTitleLabel.text = ""
        case .home:
            centerTitleLabel.text = "Home"
        case .sermons:
            centerTitleLabel.text = "Sermons"
        case .lectionary:
            centerTitleLabel.text = "Lectionary"
        case .bibleVerses:
            centerTitleLabel.text = "Bible Verses"
        case .videos:
            centerTitleLabel.text = "Videos"
        case .settings:
            centerTitleLabel.text = "More"
        }
    }
    
    private func setupButtons(model: NavBarModel) {
        switch model.screen {
            
        case .sermons:
            let image = UIImage(systemName: "chevron.left")
            leftButton.setImage(image, for: .normal)
            leftButton.imageView?.contentMode = .scaleAspectFit
        case .bibleVerses:
            let image = UIImage(systemName: "chevron.left")
            leftButton.setImage(image, for: .normal)
            leftButton.imageView?.contentMode = .scaleAspectFit
        case .videos:
            let image = UIImage(systemName: "chevron.left")
            leftButton.setImage(image, for: .normal)
            leftButton.imageView?.contentMode = .scaleAspectFit
        default:
            break
        }
    }
    
    @IBAction func didTapLeftButton(_ sender: Any) {
        onTapleftBtn?()
    }
    
    @IBAction func didTapRightButton(_ sender: Any) {
    }
    
    
}
