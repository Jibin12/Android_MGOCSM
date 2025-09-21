//
//  CommonPrayersViewController.swift
//  MGOCSM
//
//  Created by Ai on 01/05/25.
//

import UIKit

class CommonPrayersViewController: UIViewController {
    
    @IBOutlet weak var commonPrayersCV: UICollectionView!
    
    let viewModel = JSONViewModel()
    var prayers: [ShhimoModel] = []
    var prayerDict: [String: String] = [:]
    var commonPrayersTitle = [String]()
    var commonPrayersText = [String]()
    var screenTitle = ""
    var filename: String = "pampakuda"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetUp()
        if let flowLayout = commonPrayersCV.collectionViewLayout as? UICollectionViewFlowLayout {
            flowLayout.estimatedItemSize = .zero
        }
    }
    
    func initialSetUp() {
        title = screenTitle
        applyGradientToNavBar()
        navigationController?.navigationBar.tintColor = .white
        commonPrayersCV.delegate = self
        commonPrayersCV.dataSource = self
        commonPrayersCV.register(UINib(nibName: "CommonPrayersCVCell", bundle: nil), forCellWithReuseIdentifier: "CommonPrayersCVCell")
        
        
        if screenTitle.contains("Common") {
            filename = "pampakuda"
        } else {
            filename = "guidelines"
        }
        viewModel.readJSONDecoderFile(fileName: filename, modelType: [ShhimoModel].self) { result in
            switch result {
            case .success(let data):
                self.prayers = data
            case .failure(let error):
                print(error.localizedDescription)
            }
        }
    }
}

extension CommonPrayersViewController: UICollectionViewDelegate, UICollectionViewDataSource {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.prayers.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "CommonPrayersCVCell", for: indexPath) as! CommonPrayersCVCell
        cell.titleLabel.text = self.prayers[indexPath.row].heading ?? ""
        cell.subtitleLabel.text = "\(self.prayers[indexPath.row].prayers?.count ?? 0) prayers"
        
        cell.cellImg.image = filename == "pampakuda" ? UIImage(named: PampakundaImageAsset.allCases[indexPath.row].rawValue) :  UIImage(named: GidelinesImageAsset.allCases[indexPath.row].rawValue)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        collectionView.deselectItem(at: indexPath, animated: true)
        if self.prayers[indexPath.row].prayers?.count ?? 0 > 1 {
            let vc = UIStoryboard(name: "Shimo", bundle: nil).instantiateViewController(withIdentifier: "ShimoViewController") as! ShimoViewController
            vc.jsonFileName = filename
            vc.screenTitle = filename == "pampakuda" ? self.screenTitle : "Guidelines"
            vc.titleText = self.prayers[indexPath.row].heading ?? ""
            vc.isSecondScreen = true
            self.navigationController?.pushViewController(vc, animated: true)
        } else {
            let cell = collectionView.cellForItem(at: indexPath) as! CommonPrayersCVCell
            let vc = UIStoryboard(name: "PrayerDetails", bundle: nil).instantiateViewController(withIdentifier: "PrayerDetailsViewController") as! PrayerDetailsViewController
            vc.prayerTitle = cell.titleLabel.text ?? ""
            vc.prayers = self.prayers[indexPath.row].prayers?[0].prayer ?? ""
            self.present(vc, animated: true)
        }
    }
}

extension CommonPrayersViewController: UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let padding: CGFloat = 10
        let availableWidth = collectionView.bounds.width - padding * 3
        let itemWidth = availableWidth / 2
        let itemHeight: CGFloat = 150 // fixed height for all
        return CGSize(width: itemWidth, height: itemHeight)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 10, left: 10, bottom: 10, right: 10)
    }
}
