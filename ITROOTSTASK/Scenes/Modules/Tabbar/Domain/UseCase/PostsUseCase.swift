//
//  PostsUseCase.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 29/01/2026.
//

import Foundation

class PostsUseCase {
    private let repo: PostsRepositoryProtocol
    
    init(repository: PostsRepositoryProtocol) {
        self.repo = repository
    }
    
    func execute() async throws -> [PostsModelElement] {
        return try await repo.getPosts()
    }
}
