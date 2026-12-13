//
//  APIError.swift.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation

enum APIError: Error, Equatable {
    case invalidURL
    case notHTTP
    case httpStatus(Int)
    case rateLimited
    case notJSON
    case decoding
}
