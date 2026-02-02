//
//  BaseFactory.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import Foundation
import UIKit

protocol FactoryProtocol {
    var network: NetworkLayerProtocol { get }
    var viewController: UIViewController { get }
}

extension FactoryProtocol {
    var network: NetworkLayerProtocol {
        return NetworkManager()
    }
}
