//
//  PostsRepositoryProtocol.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 29/01/2026.
//

import Foundation

protocol PostsRepositoryProtocol {
    func getPosts() async throws -> [PostsModelElement]
}
