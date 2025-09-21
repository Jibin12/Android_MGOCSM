//
//  VideosViewController.swift
//  MGOCSM
//
//  Created by Ai on 06/04/25.
//

import UIKit
import WebKit

class VideosViewController: UIViewController {

    @IBOutlet weak var webView: WKWebView!
    var isRegisterFlow: Bool = false
    var loadUrl : String?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        initialSetup()
    }
    
    private func initialSetup() {
        if !isRegisterFlow {
            title = "Videos"
        } else {
            title = "Register"
        }
        applyGradientToNavBar()
        navigationController?.navigationBar.tintColor = .white
        guard let url = loadUrl else {
            return
        }
        webView.load(URLRequest(url: URL(string: url)!))
    }
}
