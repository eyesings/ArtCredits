//
//  DTODecodingTests.swift
//  ArtCreditsTests
//
//  Created by Kim Tae won on 12/12/26.
//

import Foundation
import Testing
@testable import ArtCredits

private final class BundleToken {}

private func loadFixture(_ name: String) throws -> Data {
    let bundle = Bundle(for: BundleToken.self)
    let url = try #require(bundle.url(forResource: name, withExtension: "json"))
    return try Data(contentsOf: url)
}

@MainActor
struct DTODecodingTests {
    
    @Test func 실제_검색_응답이_디코딩되고_이미지없는_작품은_nil이다() throws {
        let data = try loadFixture("search_page2_limit2_real")
        
        let result = try JSONDecoder().decode(SearchResponseDTO.self, from: data)
        
        #expect(result.pagination.limit == 2)
        #expect(result.data.count == 2)
        
        let noImage = try #require(result.data.first { $0.id == 2990})
        #expect(noImage.imageId == nil)
    }
    
    @Test func 상세에서_null이_와도_디코딩된다() throws {
        let data = try loadFixture("detail_nulls_fixture")
        
        let result = try JSONDecoder().decode(DetailResponseDTO.self, from: data)
        
        #expect(result.data.dateDisplay == nil)
        #expect(result.data.artistDisplay == nil)
        #expect(result.data.creditLine == nil)
        #expect(result.data.imageId == nil)
    }
    
    @Test func 상세에서_title이_없으면_실패한다() throws {
        let data = try loadFixture("detail_missing_title_fixture")
        
        #expect(throws: DecodingError.self){
            try JSONDecoder().decode(DetailResponseDTO.self, from: data)
        }
        
        
    }
}
