//
//  SearchResponseDTO.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/12/26.
//

import Foundation

struct SearchResponseDTO: Decodable {
    let pagination : PaginationDTO
    let data : [ArtworkSummaryDTO]
    let config: ConfigDTO
}








