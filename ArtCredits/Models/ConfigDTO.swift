//
//  ConfigDTO.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/12/26.
//

import Foundation

struct ConfigDTO: Decodable {
    let iiifUrl: String
    let websiteUrl: String
    
    enum CodingKeys: String, CodingKey {
        case iiifUrl = "iiif_url"
        case websiteUrl = "website_url"
    }
}
