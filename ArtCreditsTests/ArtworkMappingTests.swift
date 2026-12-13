//
//  ArtworkMappingTests.swift
//  ArtCreditsTests
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation
import Testing
@testable import ArtCredits

@MainActor
struct ArtworkMappingTests {
    
    @Test func searchResponseDTO_fixture_to_toDomain() throws {
        let data = try loadFixture("search_page2_limit2_real")
        let result = try JSONDecoder().decode(SearchResponseDTO.self, from: data).toDomain()
        
        #expect(result.currentPage == 2)
        #expect(result.hasNext)
        #expect(result.items.count == 2)
        #expect(result.items[0].artist == "Nasca")
        #expect(result.items[0].thumbnailURL == nil)
        #expect(result.items[1].thumbnailURL?.absoluteString == "https://www.artic.edu/iiif/2/c7a1688c-8a21-8eab-086d-3537b1506705/full/200,/0/default.jpg")
        
    }
    
    @Test func detailResponseDTO_fixture_to_toDomain() throws {
        let data = try loadFixture("detail_nulls_fixture")
        let dto = try JSONDecoder().decode(DetailResponseDTO.self, from: data)
        let detail = dto.data.toDomain(config: dto.config)
        
        #expect(detail.imageURL == nil)
        #expect(detail.webURL?.absoluteString.contains("/artworks/") == true)
    }
}
