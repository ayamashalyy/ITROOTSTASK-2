//
//  HomeViewController.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 29/01/2026.
//

import UIKit

class HomeViewController: UIViewController {
    
    @IBOutlet weak var horizontalCollectionView: UICollectionView! {
        didSet {
            horizontalCollectionView.delegate = self
            horizontalCollectionView.dataSource = self
            horizontalCollectionView.register(UINib(nibName: "HorizontalHomeCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "HorizontalHomeCollectionViewCell")
        }
    }
    
    @IBOutlet weak var verticalCollectionViewHeight: NSLayoutConstraint!
    @IBOutlet weak var verticalCollectionView: UICollectionView! {
        didSet {
            verticalCollectionView.delegate = self
            verticalCollectionView.dataSource = self
            verticalCollectionView.register(UINib(nibName: "HorizontalHomeCollectionViewCell", bundle: nil), forCellWithReuseIdentifier: "HorizontalHomeCollectionViewCell")
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    override func viewWillLayoutSubviews() {
        super.updateViewConstraints()
        DispatchQueue.main.async { [weak self] in
            guard let self = self else { return }
            self.view.layoutIfNeeded()
            self.verticalCollectionViewHeight.constant = self.verticalCollectionView.contentSize.height
            self.verticalCollectionView.layoutIfNeeded()
            self.view.layoutIfNeeded()
        }
    }
    
}

extension HomeViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, willDisplay cell: UICollectionViewCell, forItemAt indexPath: IndexPath) {
        if collectionView == verticalCollectionView {
            viewWillLayoutSubviews()
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if collectionView == horizontalCollectionView {
            return 100
        }else {
            return 100
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if collectionView == horizontalCollectionView {
            guard let cell = horizontalCollectionView.dequeueReusableCell(withReuseIdentifier: "HorizontalHomeCollectionViewCell", for: indexPath) as? HorizontalHomeCollectionViewCell else { return UICollectionViewCell() }
            
            return cell
        }else {
            guard let cell = verticalCollectionView.dequeueReusableCell(withReuseIdentifier: "HorizontalHomeCollectionViewCell", for: indexPath) as? HorizontalHomeCollectionViewCell else { return UICollectionViewCell() }
            
            return cell
        }
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if collectionView == horizontalCollectionView {
            let alert = UIAlertController(title: "Hallo", message: "\(indexPath.item + 1)", preferredStyle: .alert)
            let okAction = UIAlertAction(title: "OK", style: .default)
            alert.addAction(okAction)
            present(alert, animated: true)
        }else {
            let alert = UIAlertController(title: "Hallo", message: "\(indexPath.item + 1)", preferredStyle: .alert)
            let okAction = UIAlertAction(title: "OK", style: .default)
            alert.addAction(okAction)
            present(alert, animated: true)
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if collectionView == horizontalCollectionView {
            return CGSize(width: 150, height: 200)
        }else {
            return CGSize(width: (verticalCollectionView.frame.size.width - 10), height: 200)
        }
    }
    
}
