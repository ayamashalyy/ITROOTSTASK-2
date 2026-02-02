//
//  RegisterViewController.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import UIKit

class RegisterViewController: BaseViewController {
    
    @IBOutlet weak var haveAccountStackTapped: UIStackView!
    
    @IBOutlet weak var fullNameTF: UITextField!
    @IBOutlet weak var emailTF: UITextField!
    @IBOutlet weak var phoneTF: UITextField!
    @IBOutlet weak var passwordTF: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        haveAccountStackTapped.addTapGesture { [weak self] in
            guard let self = self else { return }
            self.navigationController?.popViewController(animated: true)
        }
        
    }
    
    @IBAction func didTapOSignUPButton(_ sender: Any) {
        guard fullNameTF.text?.isEmpty == false else {
            showAlert(title: "Warrning", message: "Please,  Enter Full Name")
            return
        }
        
        guard Validator.isValidEmail(emailTF.text ?? "") == false else {
            showAlert(title: "Warrning", message: "Please,  Enter E-mail")
            return
        }
        
        guard Validator.isValidPhone(phoneTF.text ?? "") == false else {
            showAlert(title: "Warrning", message: "Please,  Enter Phone Number")
            return
        }
        
        guard Validator.isValidPassword(passwordTF.text ?? "") == false else {
            showAlert(title: "Warrning", message: "Please,  Enter Password")
            return
        }
        
        
    }
    
}
