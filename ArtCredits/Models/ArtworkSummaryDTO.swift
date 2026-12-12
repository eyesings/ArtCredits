//
//  ArtworkSummaryDTO.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/12/26.
//

import Foundation

struct ArtworkSummaryDTO: Decodable {
    let id: Int
    let title: String
    let artistDisplay: String?
    let imageId: String?
 
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case artistDisplay = "artist_display"
        case imageId = "image_id"
    }
}
