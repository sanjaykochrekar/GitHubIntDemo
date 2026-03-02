//
//  APIRequest.swift
//  GitHubIntDemo
//
//  Created by Sanju on 28/02/26.
//


protocol APIRequest {
    var url: String { get set }
    var method: HttpMethod { get }
    var body: [String: Any] { get }
    var endPoint: String { get set }
    var header: [String: String] { get }
}

extension APIRequest {
    var body: [String: Any] {
        return [:]
    }
    
    var header: [String: String] {
        return [:]
    }
    
    var method: HttpMethod {
        return .get
    }
}
