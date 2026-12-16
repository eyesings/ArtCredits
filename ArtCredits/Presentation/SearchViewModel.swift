//
//  SearchViewModel.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/16/26.
//

import Foundation

@MainActor
final class SearchViewModel {
    private let repository: ArtworkSearching
    
    private(set) var items: [Artwork] = []
    private(set) var state: SearchState = .idle {
        didSet { onStateChange?()}
    }
    var onStateChange: (() -> Void)?
    
    init(repository: ArtworkSearching) {
        self.repository = repository
    }
    
    func search(query: String) async {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        
        state = .loading
        
        do {
            let page = try await repository.search(query: trimmed, page: 1)
            items = page.items
            state = items.isEmpty ? .empty : .loaded
        } catch {
            items = []
            state = .failed("작품을 불러오지 못했어요. 다시 시도해주세요")
        }
    }
    
}
