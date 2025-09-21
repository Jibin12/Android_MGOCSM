//
//  ListSection.swift
//  MGOCSM
//
//  Created by Ai on 22/03/25.
//

import Foundation

enum ListSection {
    case bibleVerses
    case quickAccess
    case resources
}

extension ListSection {
    var name: String {
        var sectionName = ""
        
        switch self {
        case .bibleVerses:
            sectionName = "Daily Verse"
        case .quickAccess:
            sectionName = "Quick Access"
        case .resources:
            sectionName = "Resources"
        }
        return sectionName
    }
}
