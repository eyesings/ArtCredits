//
//  APIClientTests.swift
//  ArtCreditsTests
//
//  Created by Kim Tae won on 12/13/26.
//

import Foundation
import Testing
@testable import ArtCredits

private func makeResponse(status: Int, contentType: String) -> HTTPURLResponse {
    HTTPURLResponse(
        url: URL(string: "https://example.com")!,
        statusCode: status,
        httpVersion: nil,
        headerFields: ["Content-Type": contentType]
    )!
}

@MainActor
struct APIClientTests {
    
    @Test func 상태코드_429번_rateLimited를_던진다() {
        let response = makeResponse(status: 429, contentType: "application/json")
        
        #expect(throws: APIError.rateLimited) {
            try APIClient.validate(data: Data(), response: response)
        }
    }
    
    @Test func 상태코드_500이면_httpStatus_500을_던진다() {
        let response = makeResponse(status: 500, contentType: "application/json")
        
        #expect(throws: APIError.httpStatus(500)) {
            try APIClient.validate(data: Data(), response: response)
        }
    }
    
    @Test func 상태코드_200이어도_HTML이면_notJSON을_던진다() {
        let response = makeResponse(status: 200, contentType: "text/html")
        
        #expect(throws: APIError.notJSON) {
            try APIClient.validate(data: Data(), response: response)
        }
    }
    
    @Test func 상태코드_200이고_JSON이면_data를_그대로_돌려준다() throws {
        let response = makeResponse(status: 200, contentType: "application/json")
        let data = Data("hello".utf8)
        let result = try APIClient.validate(data: data, response: response)
        
        #expect(data == result)
    }
    
    @Test func 검색_요청이_올바르게_만들어진다() throws {
        let request = try AICEndpoint.search(query: "cat", page: 2, limit: 10).makeRequest()
        
        let url = try #require(request.url?.absoluteString)
        let header = try #require(request.value(forHTTPHeaderField: "AIC-User-Agent"))
        
        #expect(url.contains("page=2"))
        #expect(url.contains("q=cat"))
        #expect(url.contains("limit=10"))
        #expect(header.contains("ArtCredits"))
    }
}
