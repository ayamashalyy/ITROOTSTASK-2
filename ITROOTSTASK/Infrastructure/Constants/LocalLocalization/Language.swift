//
//  Language.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import Foundation
import UIKit

class Language: NSObject {
    
    static func deviceLanguage() -> AppLanguage {
        return Locale.current.languageCode == "ar" ? .arabic : .english
    }

    static var appLanguage: AppLanguage {
        return UD.appLanguage ?? deviceLanguage()
    }
    
    static func setCurrentLanguage(_ lang: AppLanguage) {
        UD.appLanguage = lang
    }
    
    static var isArabic: Bool {
        return Language.appLanguage == .arabic
    }
}

extension Bundle {
    private static let swizzleLocalizationOnce: Void = {
        let originalSelector = #selector(Bundle.localizedString(forKey:value:table:))
        let swizzledSelector = #selector(Bundle.swizzledLocalizedString(forKey:value:table:))
        swizzleMethod(for: Bundle.self, originalSelector: originalSelector, swizzledSelector: swizzledSelector)
    }()
    
    static func swizzleLocalization() {
        _ = swizzleLocalizationOnce
    }
    
    @objc func swizzledLocalizedString(forKey key: String, value: String?, table tableName: String?) -> String {
        guard let path = Bundle.main.path(forResource: Language.appLanguage.languageIdentifier, ofType: "lproj"),
              let bundle = Bundle(path: path) else {
            return swizzledLocalizedString(forKey: key, value: value, table: tableName)
        }
        return bundle.swizzledLocalizedString(forKey: key, value: value, table: tableName)
    }
    
    private static func swizzleMethod(for cls: AnyClass, originalSelector: Selector, swizzledSelector: Selector) {
        guard let originalMethod = class_getInstanceMethod(cls, originalSelector),
              let swizzledMethod = class_getInstanceMethod(cls, swizzledSelector) else {
            return
        }
        let didAddMethod = class_addMethod(cls, originalSelector, method_getImplementation(swizzledMethod), method_getTypeEncoding(swizzledMethod))
        if didAddMethod {
            class_replaceMethod(cls, swizzledSelector, method_getImplementation(originalMethod), method_getTypeEncoding(originalMethod))
        } else {
            method_exchangeImplementations(originalMethod, swizzledMethod)
        }
    }
}
