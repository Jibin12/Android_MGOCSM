//
//  ContactUsViewController.swift
//  MGOCSM
//
//  Created by Ai on 09/05/25.
//

import UIKit
import MessageUI

class ContactUsViewController: UIViewController {
    
    @IBOutlet weak var nameTF: UITextField!
    @IBOutlet weak var parishTF: UITextField!
    @IBOutlet weak var mobNoTF: UITextField!
    @IBOutlet weak var messageTF: UITextField!
    @IBOutlet weak var launchEmailBtn: UIButton!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Contact Us"
        applyGradientToNavBar()
        navigationController?.navigationBar.tintColor = .white
        launchEmailBtn.layer.cornerRadius = 8
    }
    
    private func sendEmail() {
        if MFMailComposeViewController.canSendMail() {
            let mail = MFMailComposeViewController()
            mail.mailComposeDelegate = self
//          mail.setToRecipients(["tmioscappcontact@gmail.com"])
            mail.setToRecipients(["serinsabu98@gmail.com"])
            mail.setSubject("MGOCSM Feedback")
            mail.setMessageBody("<p>Name: \(nameTF.text ?? "No Name")</p><p>Parish: \(parishTF.text ?? "No Parish Name")</p><p>Mobile No: \(mobNoTF.text ?? "No Mobile Number")</p><p>Message: \(messageTF.text ?? "No Message")</p>", isHTML: true)
            present(mail, animated: true)
        } else {
            let alertVC = UIAlertController(title: "Error", message: "Sorry! Your message could not be sent", preferredStyle: .alert)
            alertVC.addAction(UIAlertAction(title: "Ok", style: .default))
            self.present(alertVC, animated: true)
        }
    }
    
    @IBAction func launchEmailBtn(_ sender: Any) {
        sendEmail()
    }
}

extension ContactUsViewController: MFMailComposeViewControllerDelegate {
    func mailComposeController(_ controller: MFMailComposeViewController, didFinishWith result: MFMailComposeResult, error: (any Error)?) {
        controller.dismiss(animated: true)
    }
}
