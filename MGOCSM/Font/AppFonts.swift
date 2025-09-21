//
//  AppFonts.swift
//  MGOCSM
//
//  Created by Ai on 20/09/25.
//

import Foundation
import UIKit

struct AppFonts {
    enum FontWeight : Int {
        case extralight = 200
        case light      = 300
        case regular    = 400     // Normal
        case medium     = 500
        case semibold   = 600
        case bold       = 700
        case extrabold  = 800
    }
//    Family: Bricolage Grotesque
//      Font Name: BricolageGrotesque-96ptExtraBold
//      Font Name: BricolageGrotesque-96ptExtraBold_Bold
//      Font Name: BricolageGrotesque-96ptExtraBold_ExtraBold
//      Font Name: BricolageGrotesque-96ptExtraBold_ExtraLight
//      Font Name: BricolageGrotesque-96ptExtraBold_Light
//      Font Name: BricolageGrotesque-96ptExtraBold_Medium
//      Font Name: BricolageGrotesque-96ptExtraBold_Regular
//      Font Name: BricolageGrotesque-96ptExtraBold_SemiBold
    private static func fontName(weight:FontWeight) -> String {
        switch weight {
        case .extralight:
            return "BricolageGrotesque-96ptExtraBold_ExtraLight"
        case .light:
            return "BricolageGrotesque-96ptExtraBold_Light"
        case .regular:
            return "BricolageGrotesque-96ptExtraBold_Regular"
        case .medium:
            return "BricolageGrotesque-96ptExtraBold_Medium"
        case .semibold:
            return "BricolageGrotesque-96ptExtraBold_SemiBold"
        case .bold:
            return "BricolageGrotesque-96ptExtraBold_Bold"
        case .extrabold:
            return "BricolageGrotesque-96ptExtraBold_ExtraBold"
        }
    }
    
    static func font(weight:FontWeight,size:CGFloat) -> UIFont {
        if let font = UIFont(name: fontName(weight: weight), size: size){
            return font
        }
        return UIFont.systemFont(ofSize: size)
    }
}
