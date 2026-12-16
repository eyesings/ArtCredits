//
//  FakeArtworkRepository.swift
//  ArtCreditsTests
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation
@testable import ArtCredits

@MainActor
final class FakeArtworkRepository:ArtworkSearching {
    var searchResult: Result<ArtworkPage, Error>
    var detailResult: Result<ArtworkDetail, Error>
    
    init(searchResult: Result<ArtworkPage, Error>, detailResult: Result<ArtworkDetail, Error>) {
        self.searchResult = searchResult
        self.detailResult = detailResult
    }
    
    func search(query: String, page: Int) async throws -> ArtworkPage {
        try searchResult.get()
    }
    
    func detail(id: Int) async throws -> ArtworkDetail {
        try detailResult.get()
    }
        
}
