//
//  ArtworkDetailDTO.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/12/26.
//

import Foundation

struct ArtworkDetailDTO: Decodable {
    let id: Int
    let title: String
    let dateDisplay: String?
    let artistDisplay: String?
    let creditLine: String?
    let imageId: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case dateDisplay = "date_display"
        case artistDisplay = "artist_display"
        case creditLine = "credit_line"
        case imageId = "image_id"
    }
}
