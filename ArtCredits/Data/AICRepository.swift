//
//  AICRepository.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation

struct AICRepository: ArtworkSearching {
    let client: APIClient
    
    init(client: APIClient = APIClient()) {
        self.client = client
    }
    
    func search(query: String, page: Int) async throws -> ArtworkPage {
        let request = try AICEndpoint.search(query: query, page: page, limit: 20).makeRequest()
        let dto = try await client.send(request, as: SearchResponseDTO.self)
        return dto.toDomain()
    }
    
    func detail(id: Int) async throws -> ArtworkDetail {
        let request = try AICEndpoint.detail(id: id).makeRequest()
        let dto = try await client.send(request, as: DetailResponseDTO.self)
        return dto.data.toDomain(config: dto.config)
    }
    
    
}
