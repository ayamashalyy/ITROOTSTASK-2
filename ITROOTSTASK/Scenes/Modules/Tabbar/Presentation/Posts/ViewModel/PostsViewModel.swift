//
//  PostsViewModel.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 29/01/2026.
//

import Foundation
import Combine

protocol PostsViewModelProtocol {
    // Inputs
    func viewDidLoad()
    
    // Outputs
    var reloadTableView: PassthroughSubject<Void, Never> { get }
    var numberOfPosts: Int { get }
    func getPost(at index: Int) -> PostsModelElement
}

class PostsViewModel: BaseViewModel, PostsViewModelProtocol {
    
    // MARK: - Private
    private let postsUseCase: PostsUseCase
    private var postsList: [PostsModelElement] = []

    init(postsUseCase: PostsUseCase) {
        self.postsUseCase = postsUseCase
    }
    
    // MARK: - Outputs
    var reloadTableView: PassthroughSubject<Void, Never> = .init()
    
    var numberOfPosts: Int {
        return self.postsList.count
    }
    
    func getPost(at index: Int) -> PostsModelElement {
        return self.postsList[index]
    }
    
    // MARK: - Inputs
    func viewDidLoad() {
        Task {
            await getPosts()
        }
    }
    
    // MARK: - Private Methods
    private
    func getPosts() async {
        isLoading.send(true)
        if NetworkMonitor.shared.isConnected {
            do {
                
                
                postsList = try await postsUseCase.execute()
                print(postsList)
                CoreDataManger.sharedCoreManger.savePostsToCoreData(items: postsList)
                
                reloadTableView.send()
            } catch {
               
                if let error = error as? NetworkError {
                   
                    print(error.localizedErrorDescription)
                    errorPublisher.send(error.localizedErrorDescription)
                } else {
                    errorPublisher.send(error.localizedDescription)
                }
            }
        }else {
            postsList = CoreDataManger.sharedCoreManger.fetchPostsFromCoreData()
            reloadTableView.send()
        }
       
        isLoading.send(false)
        
       
       
    }
}
