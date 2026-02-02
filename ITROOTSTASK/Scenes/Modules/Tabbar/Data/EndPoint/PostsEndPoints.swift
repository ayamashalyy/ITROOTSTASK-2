//
//  PostsEndPoints.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 29/01/2026.
//

import Foundation
import Alamofire

enum PostsEndPoints: Endpoint {
    
    //MARK: Cases
    case posts
    
    //MARK: Paths
    var path: String {
        switch self {
        case .posts:
            return "posts"
        }
    }
    
    //MARK: Method
    var method: HTTPMethod {
        switch self {
        case .posts:
            return .get
        }
    }
    
    //MARK: Params
    var parameters: Parameters? {
        switch self {
        default:
            return [:]
        }
    }
    
    //MARK: Encoding
    var encoding: ParameterEncoding {
        switch self {
        case .posts:
            return URLEncoding.default
        }
    }
}
