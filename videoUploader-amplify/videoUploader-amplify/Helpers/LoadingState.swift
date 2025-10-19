//
//  LoadingState.swift
//  videoUploader-amplify
//
//  Created by Alexander Jackson on 10/18/25.
//

import Foundation

enum LoadingState<T: Decodable> {
    case idle
    case loading
    case loaded(T)
    case error(String)
}
