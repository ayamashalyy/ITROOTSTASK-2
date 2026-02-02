//
//  BaseViewModel.swift
//  ITROOTSTASK
//
//  Created by Alaa Muhamed on 27/01/2026.
//

import Foundation
import Combine

protocol ViewModel {
    var cancellables: Set<AnyCancellable> { get }
    var isLoading: PassthroughSubject<Bool, Never> { get }
    var errorPublisher: PassthroughSubject<String?, Never> { get }
}

class BaseViewModel {
    var cancellables: Set<AnyCancellable> = .init()
    var isLoading: CurrentValueSubject<Bool, Never> = .init(false)
    var errorPublisher: PassthroughSubject<String, Never> = .init()
}
