//
//  SearchState.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/16/26.
//

import Foundation

enum SearchState: Equatable {
    case idle
    case loading
    case loaded
    case empty
    case failed(String)
}
