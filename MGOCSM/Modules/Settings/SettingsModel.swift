//
//  SettingsModel.swift
//  MGOCSM
//
//  Created by Ai on 09/04/25.
//

import UIKit
import Foundation

struct SettingsViewData {
    var rows: [SettingRows] = []
}

enum SettingRows: String, CaseIterable {
//    case language = "Language"
//    case appTheme = "App Theme"
    case contactUs = "Contact Us"
    case counsellingCell = "Counselling Cell"
    case register = "Want to Join us? Register here"
//    case appFeedback = "App Feedback"
//    case termsNconditions = "Terms and Conditions"
//    case privacyPolicy = "Privacy Policy"
//    case myNotification = "My Notifications"
//    case deleteAccount = "Delete Account"
}

extension SettingRows {
    var image: UIImage? {
        var imageName = ""
        switch self {
//        case .language:
//            imageName = "language"
//        case .appTheme:
//            imageName = "app_theme"
        case .contactUs:
            imageName = "contactUs"
        case .counsellingCell:
            imageName = "counselling"
        case .register:
            imageName = "register"
//        case .appFeedback:
//            imageName = "appFeedback"
//        case .termsNconditions:
//            imageName = "terms"
//        case .privacyPolicy:
//            imageName = "privacy"
//        case .myNotification:
//            imageName = "notif"
//        case .deleteAccount:
//            imageName = "more_delete_account"
        }
        return UIImage(named: imageName)
    }
}
