//
//  PostsRepository.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 29/01/2026.
//

import Foundation

class PostsRepository: PostsRepositoryProtocol {
    
    private let apiClient: NetworkLayerProtocol
    
    init(apiClient: NetworkLayerProtocol) {
        self.apiClient = apiClient
    }
}

extension PostsRepository {
    func getPosts() async throws -> [PostsModelElement] {
        let endPoint = PostsEndPoints.posts
        do {
            let response: PostsModel = try await apiClient.request(endPoint)
            return response
        } catch {
            throw error
        }
    }
}
