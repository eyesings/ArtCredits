//
//  SearchViewModelTests.swift
//  ArtCreditsTests
//
//  Created by Kim Tae won on 12/16/26.
//

import Foundation
import Testing
@testable import ArtCredits

@MainActor
struct SearchViewModelTests {
    
    @Test func 검색에_성공하면_loaded와_작품_목록() async {
        let artWorks = [
            Artwork(id: 1, title: "A", artist: nil, thumbnailURL: nil),
            Artwork(id: 2, title: "B", artist: nil, thumbnailURL: nil)
        ]
        let fake = FakeArtworkRepository (
            searchResult: .success(
                ArtworkPage(items: artWorks, currentPage: 1, hasNext: false)
            ),
            detailResult: .failure(APIError.notJSON)
        )
    
        let viewModel = SearchViewModel(repository: fake)
        await viewModel.search(query: "cat")
        
        #expect(viewModel.state == .loaded)
        #expect(viewModel.items.count == 2)
    }
    
    @Test func 검색에_성공했으나_결과가_0개인_목록() async {
        let artWork: [Artwork] = []
        let fake = FakeArtworkRepository(
            searchResult:
                    .success(
                        ArtworkPage(items: artWork, currentPage: 1, hasNext: false)
                    ),
            detailResult: .failure(APIError.notJSON)
        )
        
        let viewModel = SearchViewModel(repository: fake)
        await viewModel.search(query: "cat")
        
        #expect(viewModel.items.count == 0)
        #expect(viewModel.state == .empty)
    }
    
    @Test func 검색에_실패하면_failed_목록() async {
        let fake = FakeArtworkRepository(searchResult: .failure(APIError.notJSON), detailResult: .failure(APIError.notHTTP))
        
        let viewModel = SearchViewModel(repository: fake)
        await viewModel.search(query: "cat")
        
        #expect(viewModel.state == .failed("작품을 불러오지 못했어요. 다시 시도해주세요"))
    }
    
    @Test func 공백만_있는_검색어일때_아무일도_안함() async {
        let fake = FakeArtworkRepository(searchResult: .failure(APIError.notHTTP), detailResult: .failure(APIError.notHTTP))
        let viewModel = SearchViewModel(repository: fake)
        await viewModel.search(query: " ")
        
        #expect(viewModel.state == .idle)
    }
}
