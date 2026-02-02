//
//  SplashViewController.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import UIKit

class SplashViewController: UIViewController {
    
    @IBOutlet weak var animationLabel: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.setNavigationBarHidden(true, animated: false)
        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) { [weak self] in
            guard let self = self else { return }
            print("Navigation To Auth Module")
            self.set(LoginViewController())
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        scaleAnimation()
    }
    
    func scaleAnimation() {
        UIView.animate(withDuration: 1.0, delay: 0, options: [.autoreverse, .repeat], animations: { [weak self] in
            guard let self = self else { return }
            // Set the scale transform
            self.animationLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
        }, completion: nil)
    }
    
    func set(_ controller: UIViewController) {
        let transition: CATransition = CATransition()
        transition.duration = 0.1
        transition.type = CATransitionType.fade
        navigationController?.view.layer.add(transition, forKey: nil)
        self.navigationController?.setViewControllers([controller], animated: false)
    }
    
}
