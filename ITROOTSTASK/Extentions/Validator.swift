//
//  Validator.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 1/30/26.
//

import Foundation
import Foundation

struct Validator {
    static func isValidEmail(_ email: String) -> Bool {
        let regex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: email)
    }
    static func isValidPhone(_ phone: String) -> Bool {
        let phoneRegex = "^01[0125][0-9]{8}$"
        let phonePredicate = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return phonePredicate.evaluate(with: phone)
    }
    
    static func isValidPassword(_ pass: String) -> Bool {
            return pass.count >= 8
        }

   
}

      
                                    
