//
//  LoginViewController.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import UIKit

class LoginViewController: BaseViewController {
    
    @IBOutlet weak var dontHaveAccountTapped: UIStackView!
    
    @IBOutlet weak var phoneTF: UITextField!
    @IBOutlet weak var passwordTF: UITextField!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        dontHaveAccountTapped.addTapGesture { [weak self] in
            guard let self = self else { return }
            let vc = RegisterViewController()
            self.navigationController?.pushViewController(vc, animated: true)
        }
        
    }
    
    @IBAction func didTapOSignInButton(_ sender: Any) {
        guard Validator.isValidPhone(phoneTF.text ?? "") else {
            showAlert(title: "Warrning", message: "Please,  Enter Phone Number")
            return
        }
        
        guard Validator.isValidPassword(passwordTF.text ?? "") else {
            showAlert(title: "Warrning", message: "Please,  Enter Password")
            return
        }
        
        
        var repo: PostsRepositoryProtocol {
            return PostsRepository(apiClient: NetworkManager())
        }
        let postsUseCase = PostsUseCase(repository: repo)
        let vm = PostsViewModel(postsUseCase: postsUseCase)
        let vc = PostsViewController(viewModel: vm)
        self.navigationController?.pushViewController(vc, animated: true)
        
    }
    
}
