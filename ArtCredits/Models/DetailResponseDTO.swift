//
//  DetailResponseDTO.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/12/26.
//

import Foundation


struct DetailResponseDTO: Decodable {
    let data: ArtworkDetailDTO
    let config: ConfigDTO
}


