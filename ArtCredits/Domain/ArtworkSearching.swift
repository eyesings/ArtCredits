//
//  ArtworkSearching.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation

protocol ArtworkSearching {
    func search(query: String, page: Int) async throws -> ArtworkPage
    func detail(id: Int) async throws -> ArtworkDetail
}
