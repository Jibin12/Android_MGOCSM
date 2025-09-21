//
//  LivingSacrificeViewController.swift
//  MGOCSM
//
//  Created by Ai on 10/05/25.
//

import UIKit
import PDFKit

class LivingSacrificeViewController: UIViewController {

    let pdfView = PDFView()
    let nextPageButton = UIButton(type: .system)
    let prevPageButton = UIButton(type: .system)
    let pageNoBtn = UIButton(type: .system)
    let lastPage = 426
    
    var pageNo: Int = 1 {
        didSet {
            pageNoBtn.setTitle("\(pageNo)", for: .normal)
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Living Sacrifice"
        applyGradientToNavBar()
        navigationController?.navigationBar.tintColor = .white
        initialSetup()
        setupPrevButton()
        setupNextButton()
        setPageNoBtn(goToPageNo: 36)
        goToFirstPage(nil, goToPageNo: 36)
        
        pageNoBtn.addTarget(self, action: #selector(pageNoTapped), for: .touchUpInside)
    }
    
    @IBAction open func goToFirstPage(_ sender: Any?, goToPageNo: Int) {
        if let targetPage = self.pdfView.document?.page(at: goToPageNo-1) {
            self.pdfView.go(to: targetPage)
        }
    }
    
    @IBAction open func goToLastPage(_ sender: Any?, goToPageNo: Int) {
        if let lastPage = self.pdfView.document?.page(at: goToPageNo-1) {
            self.pdfView.go(to: lastPage)
        }
    }
    
    @objc func pageNoTapped() {
        
        // when clicked on btn , alert with textfield must open
        let alert = UIAlertController(title: "Go to Page", message: "Enter the page number you want to view", preferredStyle: .alert)
        alert.addTextField { textfield in
            // page no here
            textfield.placeholder = "Enter Page Number"
        }
        
        alert.addAction(UIAlertAction(title: "Go", style: .default, handler: { go in
            let textField = alert.textFields![0] as UITextField
            let pageNo: Int = Int(textField.text ?? "1") ?? 0
            if pageNo >= self.lastPage {
                self.goToLastPage(nil, goToPageNo: self.lastPage)
                self.setPageNoBtn(goToPageNo: self.lastPage)
                return
            }
            self.goToFirstPage(nil, goToPageNo: pageNo)
            self.setPageNoBtn(goToPageNo: pageNo)
            print("ok")
        }))
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .default, handler: { cancel in
            print("cancel")
        }))
        
        self.present(alert, animated: true)
    }
    
    private func initialSetup() {
        pdfView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pdfView)
        NSLayoutConstraint.activate([
            pdfView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            pdfView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            pdfView.topAnchor.constraint(equalTo: view.topAnchor),
            pdfView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        pdfView.autoScales = true
        pdfView.displayDirection = .horizontal
        pdfView.usePageViewController(true)
        
        guard let path = Bundle.main.url(forResource: "SSTHELIVINGSACRIFICEOnlinePublication001", withExtension: "pdf") else { return }
        if let document = PDFDocument(url: path) {
            pdfView.document = document
        }
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        nextPageButton.layer.cornerRadius = nextPageButton.frame.height / 2
        prevPageButton.layer.cornerRadius = prevPageButton.frame.height / 2
    }
    
    private func setPageNoBtn(goToPageNo: Int) {
        pageNo = goToPageNo
        pageNoBtn.setTitle("\(goToPageNo)", for: .normal)
        pageNoBtn.tintColor = .white
        pageNoBtn.backgroundColor = UIColor.systemGray.withAlphaComponent(0.8)
        pageNoBtn.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pageNoBtn)
        
        NSLayoutConstraint.activate([
            pageNoBtn.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            pageNoBtn.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            pageNoBtn.heightAnchor.constraint(equalToConstant: 30),
            pageNoBtn.widthAnchor.constraint(equalToConstant: 30)
        ])
    }
    
    private func setupNextButton() {
        nextPageButton.setImage(UIImage(systemName: "chevron.right"), for: .normal)
        nextPageButton.tintColor = .white
        nextPageButton.backgroundColor = UIColor.systemGray.withAlphaComponent(0.8)
        nextPageButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(nextPageButton)
        
        NSLayoutConstraint.activate([
            nextPageButton.trailingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.trailingAnchor, constant: -16),
            nextPageButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            nextPageButton.widthAnchor.constraint(equalToConstant: 40),
            nextPageButton.heightAnchor.constraint(equalToConstant: 40)
        ])
        
        nextPageButton.addTarget(self, action: #selector(goToNextPage), for: .touchUpInside)
    }
    
    private func setupPrevButton() {
        prevPageButton.setImage(UIImage(systemName: "chevron.left"), for: .normal)
        prevPageButton.tintColor = .white
        prevPageButton.backgroundColor = UIColor.systemGray.withAlphaComponent(0.8)
        prevPageButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(prevPageButton)
        
        NSLayoutConstraint.activate([
            prevPageButton.leadingAnchor.constraint(equalTo: view.safeAreaLayoutGuide.leadingAnchor, constant: 16),
            prevPageButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),
            prevPageButton.widthAnchor.constraint(equalToConstant: 40),
            prevPageButton.heightAnchor.constraint(equalToConstant: 40)
        ])
        
        prevPageButton.addTarget(self, action: #selector(goToPrevPage), for: .touchUpInside)
    }
    
    @objc private func goToPrevPage() {
        if pdfView.canGoToPreviousPage {
            UIView.transition(with: pdfView, duration: 1.0, options: [.transitionCurlDown]) {
                if self.pageNo > 1 {
                    self.pageNo -= 1
                }
                self.pdfView.goToPreviousPage(nil)
            }
        }
    }
    
    
    @objc private func goToNextPage() {
        if pdfView.canGoToNextPage {
            UIView.transition(with: pdfView, duration: 1.5, options: [.transitionCurlUp]) {
                if self.pageNo <= self.lastPage {
                    self.pageNo += 1
                }
                self.pdfView.goToNextPage(nil)
            }
        }
    }

}
