//
//  ArtworkDetail.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation

struct ArtworkDetail: Equatable {
    let id: Int
    let title: String
    let artist: String?
    let date: String?
    let creditLine: String?
    let imageURL: URL?
    let webURL: URL?
}
