//
//  MainNetworkServiceTest.swift
//  GitHubIntDemoTests
//
//  Created by Sanju on 01/03/26.
//

import Testing
import Foundation

@testable import GitHubIntDemo


final class MockHTTPClient: HTTPClient, @unchecked Sendable {
   
    let mockData: Data
    let mockResponse: URLResponse
    let mockError: Error?
    
    init(data: Data, response: URLResponse? = nil, error: Error? = nil) {
        self.mockData = data
        self.mockError = error
        self.mockResponse = response ?? HTTPURLResponse()
    }
    
    func data(for request: URLRequest) async throws -> (Data, URLResponse) {
        if let error = mockError { throw error }
        return (mockData, mockResponse)
    }
}

struct MockRequest: APIRequest {
    var url: String = "https://test.com"

    var endPoint: String = ""

}

@Suite("Network Service Tests")
struct MainNetworkServiceTests {
    
    
    @Test("Fetch returns success when receiving valid JSON and 200 OK")
    func testFetchSuccess() async throws {
        let mockData = #"{"key": "mit", "name": "MIT License"}"#.data(using: .utf8)!
        
        let mockResponse = HTTPURLResponse(
            url: URL(string: "https://test.com")!,
            statusCode: 200,
            httpVersion: nil,
            headerFields: nil
        )!
        
        let mockClient = MockHTTPClient(data: mockData, response: mockResponse)
        let service = await MainNetworkService(session: mockClient)
        
        let result: Result<GitHubLicense, APIError> = await service.fetch(
            request: MockRequest(),
            type: GitHubLicense.self
        )
        
        switch result {
            case .success(let license):
                #expect(license.key == "mit")
                #expect(license.name == "MIT License")
            case .failure(let error):
                Issue.record("Expected success, but got \(error)")
        }
    }
}
