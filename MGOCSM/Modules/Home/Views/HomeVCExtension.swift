//
//  HomeVCExtension.swift
//  MGOCSM
//
//  Created by Ai on 22/03/25.
//

import Foundation
import UIKit

extension HomeVC {
    func createCompositionalLayout() -> UICollectionViewCompositionalLayout {
        UICollectionViewCompositionalLayout { [weak self] sectionIndex, layoutEnvironment -> NSCollectionLayoutSection? in
            
            guard let self = self else { return nil }
            let section = self.viewModel.sectionsData[sectionIndex]
            
            switch section {
            case .bibleVerses:
                let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .estimated(200))
                let bibleVerseItem = NSCollectionLayoutItem(layoutSize: itemSize)
                let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .estimated(200))
                let group = NSCollectionLayoutGroup.horizontal(layoutSize: groupSize, subitems: [bibleVerseItem])
                let section = NSCollectionLayoutSection(group: group)
                section.interGroupSpacing = 16
                section.contentInsets = .init(top: 0, leading: 16, bottom: 0, trailing: 16)
                section.boundarySupplementaryItems = [supplementaryHeaderItem()]
                return section
            case .quickAccess:
                
                let lectionaryItem = NSCollectionLayoutItem(layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1)))
                
                lectionaryItem.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 0, bottom: 8, trailing: 4)
                
                let FAQItem = NSCollectionLayoutItem(layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1)))
                FAQItem.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 4, bottom: 8, trailing: 0)
                
                let leadingGroup = NSCollectionLayoutGroup.vertical(layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.5), heightDimension: .fractionalHeight(0.5)),repeatingSubitem: lectionaryItem, count: 2)
                
                let trailingGroup = NSCollectionLayoutGroup.vertical(layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(0.5), heightDimension: .fractionalHeight(0.5)), repeatingSubitem: FAQItem, count: 2)
                // combine all together
                let mainWithPairGroup = NSCollectionLayoutGroup.horizontal(layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(1.0), heightDimension: .absolute(300)), subitems: [leadingGroup, trailingGroup])
                
                let section = NSCollectionLayoutSection(group: mainWithPairGroup)
                section.contentInsets = .init(top: 0, leading: 16, bottom: 0, trailing: 16)
                section.boundarySupplementaryItems = [supplementaryHeaderItem()]
                return section
                
            case .resources:
                
                let livingSacrificeItem = NSCollectionLayoutItem(layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1/3)))
                
                livingSacrificeItem.contentInsets = NSDirectionalEdgeInsets(top: 0, leading: 4, bottom: 8, trailing: 0)
                
                let group = NSCollectionLayoutGroup.vertical(layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1)), repeatingSubitem: livingSacrificeItem, count: 3)
                
                let combinedGroup = NSCollectionLayoutGroup.vertical(layoutSize: NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(680)), subitems: [group])
                
                let section = NSCollectionLayoutSection(group: combinedGroup)
                section.contentInsets = .init(top: 0, leading: 16, bottom: 0, trailing: 16)
                section.boundarySupplementaryItems = [supplementaryHeaderItem()]
                return section
            }
        }
    }
    
    private func supplementaryHeaderItem() -> NSCollectionLayoutBoundarySupplementaryItem {
        .init(layoutSize: .init(widthDimension: .fractionalWidth(1), heightDimension: .absolute(50)), elementKind: UICollectionView.elementKindSectionHeader, alignment: .top)
    }
}
