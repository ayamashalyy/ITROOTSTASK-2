//
//  Environment.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import Foundation

struct Enviroment {
    // Remote URL from Info.plist
    static var baseURL: String = {
        guard let urlString = Bundle.main.object(forInfoDictionaryKey: "BaseUrl") as? String,
              !urlString.isEmpty else {
            fatalError("BASE_URL not found in Info.plist")
        }
        let trimmed = urlString.trimmingCharacters(in: .whitespacesAndNewlines)
        return trimmed.hasSuffix("/") ? String(trimmed.dropLast()) : trimmed
    }()
    
    // Current active URL based on settings
    static var currentBaseURL: String {
        // Default to remote
        return baseURL
    }
    
}
