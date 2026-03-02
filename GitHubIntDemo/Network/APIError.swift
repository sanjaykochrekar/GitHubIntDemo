//
//  APIError.swift
//  GitHubIntDemo
//
//  Created by Sanju on 28/02/26.
//



enum APIError: Error {
    case somethingWentWrong
    case parsingError
    case invalideUrl
    case networkError
    case badServerResponse
    case noDataInResponse
}
