//
//  HTTPClient.swift
//  GitHubIntDemo
//
//  Created by Sanju on 28/02/26.
//


import Foundation

protocol HTTPClient: Sendable {
    
    // method signature same as URLSession method `data`
    // to make network client testable
    func data(
        for request: URLRequest,
        delegate: (any URLSessionTaskDelegate)?
    ) async throws -> (Data, URLResponse)
}

extension HTTPClient {
    
    func data(
        for request: URLRequest,
        delegate: (any URLSessionTaskDelegate)? = nil
    ) async throws -> (Data, URLResponse) {
        return try await self.data(for: request, delegate: delegate)
    }
    
}


extension URLSession: HTTPClient { }
