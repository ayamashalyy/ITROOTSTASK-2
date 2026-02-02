//
//  PostsViewController.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 29/01/2026.
//

import UIKit
import Combine

class PostsViewController: BaseViewControllerWithVM<PostsViewModel> {
    
    @IBOutlet weak var tableView: UITableView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        tableView.dataSource = self
        tableView.delegate = self
        tableView.register(UINib(nibName: "PostsCell", bundle: nil), forCellReuseIdentifier: "PostsCell")
    }
    
    @IBAction func settingAction(_ sender: Any) {
        let vc = BaseSettingViewController()
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    
    override func bind() {
        super.bind()
        viewModel.viewDidLoad()
        
        viewModel.reloadTableView.receive(on: DispatchQueue.main)
            .sink { [weak self] in
                self?.tableView.reloadData()
            }
            .store(in: &cancellables)
        
        // Test network directly
//        Task {
//            let url = URL(string: "https://jsonplaceholder.typicode.com/posts")!
//            let request = URLRequest(url: url)
//            
//            do {
//                let (data, _) = try await URLSession.shared.data(for: request)
//                print("✅ Direct network call succeeded: \(data.count) bytes")
//            } catch {
//                print("❌ Direct network call failed: \(error)")
//            }
//        }
        
    }
    
}

extension PostsViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfPosts
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "PostsCell") as! PostsCell
        cell.configrationCell(Model: viewModel.getPost(at: indexPath.row))
        return cell
    }
}
