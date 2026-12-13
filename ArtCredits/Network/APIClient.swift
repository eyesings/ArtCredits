//
//  APIClient.swift
//  ArtCredits
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation

struct APIClient {
    let session: URLSession
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func send<T: Decodable>(_ request: URLRequest, as type: T.Type) async throws -> T {
        let (data, response) = try await session.data(for: request)
        let validData = try Self.validate(data: data, response: response)
        
        do {
            return try JSONDecoder().decode(T.self, from: validData)
        } catch {
            throw APIError.decoding
        }
    }
    
    static func validate(data: Data, response: URLResponse) throws -> Data {
        guard let http = response as? HTTPURLResponse else {
            throw APIError.notHTTP
        }
        
        if http.statusCode == 429 {
            throw APIError.rateLimited
        }
        
        guard (200..<300).contains(http.statusCode) else {
            throw APIError.httpStatus(http.statusCode)
        }
        
        let contentType = http.value(forHTTPHeaderField: "Content-Type") ?? ""
        guard contentType.contains("application/json") else {
            throw APIError.notJSON
        }
        
        return data
    }
}
