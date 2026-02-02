//
//  AppDelegate+SetRoot.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import UIKit
import IQKeyboardManagerSwift
import IQKeyboardToolbarManager

extension AppDelegate {
    
    func setRoot(_ controller: UIViewController, animated: Bool) {
        IQKeyboardManager.shared.toolbarConfiguration.doneBarButtonConfiguration = .init(title: "Done".localized)
        guard let window = (UIApplication.shared.delegate as? AppDelegate)?.window  else {
            return
        }
        UIView.appearance().semanticContentAttribute = Language.isArabic ? .forceRightToLeft : .forceLeftToRight
        let rootVC = UINavigationController(rootViewController: controller)
        rootVC.navigationController?.setNavigationBarHidden(true, animated: false)
        rootVC.navigationController?.isNavigationBarHidden = true
        window.rootViewController = rootVC
        window.makeKeyAndVisible()
        if animated {
            UIView.transition(with: window, duration: 0.3, options: .transitionCrossDissolve, animations: {})
        }
    }
    
}
