//
//  String+Localization.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import Foundation

extension String {
    //Localize
    var localized: String {
        return NSLocalizedString(self, comment: "")
    }
}
