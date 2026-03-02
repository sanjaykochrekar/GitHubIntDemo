//
//  NetworkService.swift
//  GitHubIntDemo
//
//  Created by Sanju on 28/02/26.
//



protocol NetworkService {
    func fetch<T: Decodable & Sendable>(request: APIRequest, type: T.Type) async -> Result<T, APIError>
}
