//
//  ArtworkPage.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation

struct ArtworkPage: Equatable {
    let items: [Artwork]
    let currentPage: Int
    let hasNext: Bool
}
