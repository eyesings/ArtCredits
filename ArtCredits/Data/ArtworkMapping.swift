//
//  ArtworkMapping.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation

extension ArtworkSummaryDTO {
    func toDomain(iiifUrl: String) -> Artwork {
        Artwork(
            id: id,
            title: title,
            artist: artistDisplay?.components(separatedBy: "\n").first,
            thumbnailURL: imageId.flatMap{
                URL(string: "\(iiifUrl)/\($0)/full/200,/0/default.jpg")
            }
        )
    }
}

extension SearchResponseDTO {
    func toDomain() -> ArtworkPage {
        ArtworkPage(
            items: data.map{$0.toDomain(iiifUrl: config.iiifUrl )},
            currentPage: pagination.currentPage,
            hasNext: pagination.currentPage < pagination.totalPages && pagination.currentPage * pagination.limit < 1000
        )
    }
}

extension ArtworkDetailDTO {
    func toDomain(config: ConfigDTO) -> ArtworkDetail {
        ArtworkDetail(
            id: id,
            title: title,
            artist: artistDisplay?.components(separatedBy: "\n").first,
            date: dateDisplay,
            creditLine: creditLine,
            imageURL: imageId.flatMap{URL(string:"\(config.iiifUrl)/\($0)/full/843,/0/default.jpg")},
            webURL: URL(string: "\(config.websiteUrl)/artworks/\(id)")
        )
    }
}
