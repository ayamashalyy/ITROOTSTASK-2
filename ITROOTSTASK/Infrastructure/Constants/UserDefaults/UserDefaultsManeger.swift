//
//  UserDefaultsManeger.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import Foundation

// MARK: - ...  Defaults properties
var UD: Defaults {
    if Defaults.Static.instance == nil {
        Defaults.Static.instance = Defaults()
    }
    return Defaults.Static.instance!
}

// MARK: - ...  Defaults properties
internal class Defaults {
    
    struct Static {
        static var instance: Defaults?
    }
    
    @StoredDefaults("LanguageState")
    var languageState: Bool?
    
    @StoredDefaults("OnBoardingState")
    var onBoardingState: Bool?
    
    @StoredDefaults("firstLogin")
    var firstLogin: Bool?
    
    @StoredDefaults("AccessToken")
    var accessToken: String?
    
    @StoredDefaults("AppLanguage")
    var appLanguage: AppLanguage?
    
    @StoredDefaults("LastLanguage")
    var lastLanguage: String?
}
