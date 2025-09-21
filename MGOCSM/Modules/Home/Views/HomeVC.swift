//
//  HomeVCViewController.swift
//  MGOCSM
//
//  Created by Ai on 22/03/25.
//

import UIKit

final class HomeVC: UIViewController {
    
    @IBOutlet weak var mainCollView: UICollectionView!
    var viewModel = HomeViewModel()
    
    var featuredItems: [FeaturedItem] = [
        FeaturedItem(title: "Lectionary", subtitle: "", imageName: "sermon_image", showPlayButton: true),
        FeaturedItem(title: "FAQs", subtitle: "", imageName: "community_image", showPlayButton: false),
        FeaturedItem(title: "Sheshimo Namaskaram", subtitle: "Book of Common Prayer", imageName: "community_image", showPlayButton: false),
        FeaturedItem(title: "Videos", subtitle: "", imageName: "community_image", showPlayButton: false)
    ]
    
    var resources: [Resources] = [
        Resources(title: "Living Sacrifice", imageName: ""),
        Resources(title: "Common Prayers", imageName: ""),
        Resources(title: "Guidelines", imageName: "")
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
    }
    
    func initialSetup() {
        title = "MGOCSM"
        applyGradientToNavBar()
        applyGradientToTabBar()
        tabBarController?.tabBar.items?.forEach { $0.setTitleTextAttributes([.foregroundColor: UIColor(hex: "#f5f5f4")], for: .selected) }
        tabBarController?.tabBar.tintColor = UIColor(hex: "#f5f5f4")
        self.viewModel.addSectionsInMainList()
        mainCollView.delegate = self
        mainCollView.dataSource = self
        setupCollView()
    }
    
    private func setupCollView() {
        // register header
        let nib = UINib(nibName: "CollectionHeaderReusableView", bundle: nil)
        mainCollView.register(nib, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: "CollectionHeaderReusableView")
        mainCollView.register(UINib(nibName: "LectionaryCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "LectionaryCollectionViewCell")
        mainCollView.register(UINib(nibName: "BibleVersesCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "BibleVersesCollectionViewCell")
        mainCollView.register(UINib(nibName: "GeneralPrayersCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "GeneralPrayersCollectionViewCell")
        mainCollView.register(UINib(nibName: "ChurchLocatorCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "ChurchLocatorCollectionViewCell")
        mainCollView.register(UINib(nibName: "VideosCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "VideosCollectionViewCell")
        mainCollView.register(UINib(nibName: "SermonsCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "SermonsCollectionViewCell")
        mainCollView.register(UINib(nibName: "LiturgyCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "LiturgyCollectionViewCell")
        mainCollView.collectionViewLayout = createCompositionalLayout()
    }
}

extension HomeVC: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return self.viewModel.sectionsData.count
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        switch viewModel.sectionsData[section] {
            
        case .bibleVerses:
            return 1
        case .quickAccess:
            return featuredItems.count
        case .resources:
            return resources.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let section = viewModel.sectionsData[indexPath.section]
        switch section {
            
        case .bibleVerses:
            
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BibleVersesCollectionViewCell", for: indexPath) as? BibleVersesCollectionViewCell else { return UICollectionViewCell() }
            cell.shareBtnTappedInCell = { [weak self] in
                let text = """
                                \(cell.chapterLabel.text ?? "")
                                \(cell.bibleVerseLabel.text ?? "")
                                """
                let textURL = FileManager.default.temporaryDirectory.appendingPathComponent("verses.txt")
                try? text.write(to: textURL, atomically: true, encoding: .utf8)
                
                let activityViewController = UIActivityViewController(activityItems: [textURL], applicationActivities: nil)
                activityViewController.activityItemsConfiguration = [UIActivity.ActivityType.message] as? UIActivityItemsConfigurationReading
                self?.present(activityViewController, animated: true)
            }
            return cell
        case .quickAccess:
            let item = featuredItems[indexPath.item]
            switch item.title {
            case "Lectionary":
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LectionaryCollectionViewCell", for: indexPath) as? LectionaryCollectionViewCell else { return UICollectionViewCell() }
                cell.topLabel.text = "Lectionary"
                if let image = UIImage(named: "lectionary") {
                    cell.sermonImg.image = image
                } else {
                    print("Image not found: lectionary")
                }
                return cell
            case "FAQs":
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LectionaryCollectionViewCell", for: indexPath) as? LectionaryCollectionViewCell else { return UICollectionViewCell() }
                cell.topLabel.text = "FAQs"
                if let image = UIImage(named: "faq") {
                    cell.sermonImg.image = image
                } else {
                    print("Image not found: sermon")
                }
                return cell
                
            case "Sheshimo Namaskaram":
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "GeneralPrayersCollectionViewCell", for: indexPath) as? GeneralPrayersCollectionViewCell else { return UICollectionViewCell() }
                cell.nameLabel.text = "Sheshimo Namaskaram"
                if let image = UIImage(named: "shimo") {
                    cell.sermonImg.image = image
                } else {
                    print("Image not found: sermon")
                }
                return cell
            case "Videos":
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "VideosCollectionViewCell", for: indexPath) as? VideosCollectionViewCell else { return UICollectionViewCell() }
                cell.nameLabel.text = "Videos"
                if let image = UIImage(named: "video") {
                    cell.sermonImg.image = image
                } else {
                    print("Image not found: sermon")
                }
                return cell
            default:
                // Fallback cell if title doesn't match
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LectionaryCollectionViewCell", for: indexPath) as? LectionaryCollectionViewCell else { return UICollectionViewCell() }
                return cell
            }
        case .resources:
            let item = resources[indexPath.row]
            switch item.title {
            case "Living Sacrifice":
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LiturgyCollectionViewCell", for: indexPath) as? LiturgyCollectionViewCell else { return UICollectionViewCell() }
                cell.nameLabel.text = "Living Sacrifice"
                if let image = UIImage(named: "livingSacrifice") {
                    cell.sermonImg.image = image
                } else {
                    print("Image not found: sermon")
                }
                return cell
                
            case "Common Prayers" :
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LiturgyCollectionViewCell", for: indexPath) as? LiturgyCollectionViewCell else { return UICollectionViewCell() }
                cell.nameLabel.text = "Common Prayers (Pampakuda)"
                if let image = UIImage(named: "commonPrayer") {
                    cell.sermonImg.image = image
                } else {
                    print("Image not found: sermon")
                }
                return cell
                
            case "Guidelines" :
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LiturgyCollectionViewCell", for: indexPath) as? LiturgyCollectionViewCell else { return UICollectionViewCell() }
                cell.nameLabel.text = "Guidelines"
                if let image = UIImage(named: "guidelines") {
                    cell.sermonImg.image = image
                } else {
                    print("Image not found: sermon")
                }
                return cell
                
                
            default:
                // Fallback cell if title doesn't match
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "LectionaryCollectionViewCell", for: indexPath) as? LectionaryCollectionViewCell else { return UICollectionViewCell() }
                return cell
            }
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        switch kind {
        case UICollectionView.elementKindSectionHeader:
            let section = self.viewModel.sectionsData[indexPath.section]
            let header = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: "CollectionHeaderReusableView", for: indexPath) as! CollectionHeaderReusableView
            switch section {
            case .bibleVerses:
                header.setup(item: "")
            case .quickAccess:
                header.setup(item: ListSection.quickAccess.name)
            case .resources:
                header.setup(item: ListSection.resources.name)
            }
            return header
        default:
            return UICollectionReusableView()
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let section = viewModel.sectionsData[indexPath.section]
        
        switch section {
            
        case .bibleVerses:
            let cell = collectionView.cellForItem(at: indexPath) as! BibleVersesCollectionViewCell
            let vc = UIStoryboard(name: "BibleVerses", bundle: nil).instantiateViewController(identifier: "BibleVersesViewController") as! BibleVersesViewController
            vc.isVersesImgHidden = true
            vc.chapterText = cell.chapterLabel.text ?? ""
            vc.verseText = cell.bibleVerseLabel.text ?? ""
            navigationController?.pushViewController(vc, animated: true)
            
        case .quickAccess:
            let item = featuredItems[indexPath.item]
            switch item.title {
            case "Lectionary":
                let vc = UIStoryboard(name: "Lectionary", bundle: nil).instantiateViewController(identifier: "LectionaryViewController") as! LectionaryViewController
                navigationController?.pushViewController(vc, animated: true)
                
            case "FAQs":
                let vc = UIStoryboard(name: "FAQ", bundle: nil).instantiateViewController(identifier: "FAQViewController") as! FAQViewController
                navigationController?.pushViewController(vc, animated: true)
                
            case "Sheshimo Namaskaram":
                let vc = UIStoryboard(name: "Shimo", bundle: nil).instantiateViewController(identifier: "ShimoViewController") as! ShimoViewController
                navigationController?.pushViewController(vc, animated: true)
            case "Videos":
                let vc = UIStoryboard(name: "Videos", bundle: nil).instantiateViewController(identifier: "VideosViewController") as! VideosViewController
                vc.loadUrl = "https://www.youtube.com/@eMGOCSM/playlists"
                navigationController?.pushViewController(vc, animated: true)
                
            default:
                print("No VC for \(item.title)")
            }
        case .resources:
            let item = resources[indexPath.row]
            switch item.title {
            case "Living Sacrifice":
                let vc = UIStoryboard(name: "LivingSacrifice", bundle: nil).instantiateViewController(identifier: "LivingSacrificeViewController") as! LivingSacrificeViewController
                navigationController?.pushViewController(vc, animated: true)
                
            case "Common Prayers":
                let vc = UIStoryboard(name: "CommonPrayers", bundle: nil).instantiateViewController(identifier: "CommonPrayersViewController") as! CommonPrayersViewController
                vc.screenTitle = "Common Prayers (Pampakuda)"
                navigationController?.pushViewController(vc, animated: true)
                
            case "Guidelines":
                let vc = UIStoryboard(name: "CommonPrayers", bundle: nil).instantiateViewController(identifier: "CommonPrayersViewController") as! CommonPrayersViewController
                vc.screenTitle = "Guidelines"
                navigationController?.pushViewController(vc, animated: true)
                
            default:
                print("No VC for \(item.title)")
            }
        }
    }
}
