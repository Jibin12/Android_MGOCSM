//
//  HomeViewModel.swift
//  MGOCSM
//
//  Created by Ai on 22/03/25.
//

import UIKit

class HomeViewModel: NSObject {
    var sectionsData = [ListSection]()
    
    func addSectionsInMainList() {
        addBibleVerses()
        addSermons()
        addResources()
    }
    
    func addBibleVerses() {
        appendMainSections(section: .bibleVerses)
    }
    
    func addSermons() {
        appendMainSections(section: .quickAccess)
    }
    
    func addResources() {
        appendMainSections(section: .resources)
    }
    
    private func appendMainSections(section:ListSection) {
        if !(self.sectionsData.contains(section)){
            self.sectionsData.append(section)
        }
    }
}
