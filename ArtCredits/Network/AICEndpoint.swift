//
//  AICEndpoint.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation

enum AICEndpoint {
    case search(query: String, page: Int, limit: Int)
    case detail(id: Int)
    
    func makeRequest() throws -> URLRequest {
        
        var components = URLComponents()
        components.scheme = "https"
        components.host = "api.artic.edu"
        
        switch self {
        case .search(let query, let page, let limit):
            components.path = "/api/v1/artworks/search"
            components.queryItems = [
                URLQueryItem(name: "q", value: query),
                URLQueryItem(name: "query[term][is_public_domain]", value: "true"),
                URLQueryItem(name: "fields", value: "id,title,image_id,artist_display"),
                URLQueryItem(name: "page", value: String(page)),
                URLQueryItem(name: "limit", value: String(limit))
            ]
        case .detail(let id):
            components.path = "/api/v1/artworks/\(id)"
            components.queryItems = [
                URLQueryItem(name: "fields", value: "id,title,artist_display,date_display,credit_line,copyright_notice,image_id")
            ]
        }
        
        guard let url = components.url else { throw APIError.invalidURL}
        var request = URLRequest(url: url)
        request.setValue("ArtCredits (github.com/eyesings/ArtCredits)", forHTTPHeaderField: "AIC-User-Agent")
        
        return request
    }
}
