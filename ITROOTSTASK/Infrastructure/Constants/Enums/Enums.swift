//
//  Enums.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import Foundation
import UIKit

enum AppLanguage: Int, Codable {
    case english = 1
    case arabic = 2
    
    var languageIdentifier: String {
        switch self {
        case .arabic:
            return "ar"
        case .english:
            return "en"
        }
    }
    
    init?(languageIdentifier: String) {
        switch languageIdentifier {
        case "en":
            self = .english
        case "ar":
            self = .arabic
        default:
            return nil
        }
    }
}

protocol AppError: Error {
    var localizedErrorDescription: String { get }
}
