//
//  PostsModel.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 29/01/2026.
//

import Foundation

// MARK: - PostsModelElement
struct PostsModelElement: Codable {
    let userID, id: Int?
    let title, body: String?

    enum CodingKeys: String, CodingKey {
        case userID = "userId"
        case id, title, body
    }
}

typealias PostsModel = [PostsModelElement]
