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
    private var lastQuery = ""
    private var currentPage = 0
    private var hasNext = false
    private(set) var isLoadingNextPage = false {
        didSet{onStateChange?()}
    }
    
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
        lastQuery = trimmed
        
        state = .loading
        
        do {
            let page = try await repository.search(query: trimmed, page: 1)
            items = page.items
            currentPage = page.currentPage
            hasNext = page.hasNext
            state = items.isEmpty ? .empty : .loaded
        } catch {
            items = []
            hasNext = false
            state = .failed(message(for: error))
        }
    }
    
    private func message(for error:Error) -> String {
        if (error as? APIError) == .rateLimited {
            return "요청이 많아요. 잠시 후 다시 시도해주세요."
        }
        
        return "작품을 불러오지 못했어요. 다시 시도해주세요"
    }
    
    func retry() async {
        await search(query: lastQuery)
    }
    
    func loadNextPage() async {
        guard state == .loaded, hasNext, !isLoadingNextPage else { return }
        
        isLoadingNextPage = true
        defer { isLoadingNextPage = false}
        
        do {
            let page = try await repository.search(query: lastQuery, page: currentPage + 1)
            items += page.items
            currentPage = page.currentPage
            hasNext = page.hasNext
        } catch {
            
        }
    }
    
}
