//
//  BaseSettingViewController.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 29/01/2026.
//

import UIKit

class BaseSettingViewController: BaseViewController {
    
    @IBOutlet weak var changeLanguageTappedView: UIView!
    @IBOutlet weak var logoutTappedView: UIView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        changeLanguageTappedView.addTapGesture { [weak self] in
            guard let self = self else { return }
            
            if Language.appLanguage == .english {
                Language.setCurrentLanguage(.arabic)
            }else{
                Language.setCurrentLanguage(.english)
            }
            
            let vc = SplashViewController()
            self.set(vc)
            
        }
        
        logoutTappedView.addTapGesture { [weak self] in
            guard let self = self else { return }
            let alert = UIAlertController(title: "Logout", message: "Are you sure, you want to logout ?", preferredStyle: .alert)
            let okAction = UIAlertAction(title: "OK", style: .default) { [weak self] action in
                guard let self = self else { return }
                let vc = SplashViewController()
                self.set(vc)
            }
            let cancelAction = UIAlertAction(title: "Cancel", style: .cancel)
            alert.addAction(okAction)
            alert.addAction(cancelAction)
            self.present(alert, animated: true)
        }
        
    }
    
    //override func viewWillAppear(_ animated: Bool) {
    //    super.viewWillAppear(animated)
    //    navigationController?.setNavigationBarHidden(false, animated: false)
    //}
    //
    //override func viewWillDisappear(_ animated: Bool) {
    //    super.viewWillDisappear(animated)
    //    navigationController?.setNavigationBarHidden(true, animated: false)
    //}
    
}
