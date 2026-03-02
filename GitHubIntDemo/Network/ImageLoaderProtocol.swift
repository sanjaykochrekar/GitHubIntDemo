//
//  ImageLoaderProtocol.swift
//  GitHubIntDemo
//
//  Created by Sanju on 01/03/26.
//

import UIKit


protocol ImageLoaderProtocol: Sendable {
    func fetchImage(from url: URL) async throws -> UIImage
}

final class ImageLoader: ImageLoaderProtocol {
    private let cache = URLCache(
        memoryCapacity: 20 * 1024 * 1024,
        diskCapacity: 100 * 1024 * 1024,
        directory: nil
    )
    
    private lazy var session: URLSession = {
        let config = URLSessionConfiguration.default
        config.urlCache = cache
        config.requestCachePolicy = .returnCacheDataElseLoad
        return URLSession(configuration: config)
    }()
    
    func fetchImage(from url: URL) async throws -> UIImage {
        let request = URLRequest(url: url)
        
        if let cachedResponse = cache.cachedResponse(for: request),
           let image = UIImage(data: cachedResponse.data) {
            return image
        }
        
        let (data, response) = try await session.data(for: request)
        
        guard (response as? HTTPURLResponse)?.statusCode == 200,
              let image = UIImage(data: data) else {
            throw URLError(.badServerResponse)
        }
        
        return image
    }
}
