//
//  MainNetworkService.swift
//  GitHubIntDemo
//
//  Created by Sanju on 28/02/26.
//



import Foundation


final class MainNetworkService: NetworkService {
    
    static let shared: MainNetworkService = MainNetworkService()
    
    private let session: HTTPClient
    
    init(session: HTTPClient = URLSession.shared) {
        self.session = session
    }
    
    func fetch<T: Decodable & Sendable>(request: any APIRequest, type: T.Type) async -> Result<T, APIError> {
        guard let urlRequest = getRequest(request: request) else {
            return .failure(.invalideUrl)
        }
        
        do {
            let (data, response) = try await session.data(for: urlRequest)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                return .failure(.badServerResponse)
            }
            
            guard let decodedData = getDecodedResponse(data: data, type: type) else {
                return .failure(.noDataInResponse)
            }
            
            return .success(decodedData)
        } catch {
            return .failure(.networkError)
        }
    }
    
    private func getDecodedResponse<T: Decodable>(data: Data, type: T.Type) -> T? {
        let decoder = JSONDecoder()
        do {
            let response = try decoder.decode(type, from: data)
            return response
        } catch {
            debugPrint(error)
        }
        return nil
    }
    
    private func getRequest(request: APIRequest) -> URLRequest? {
        guard let url = getUrl(for: request) else {
            return nil
        }
        
        var urlRequest = URLRequest(url: url)
        urlRequest.httpMethod = request.method.rawValue
        
        if request.method != .get, let body = getEncodedDict(request.body) {
            urlRequest.httpBody = body
        }
        
        for (key, value) in request.header {
            urlRequest.setValue(value, forHTTPHeaderField: key)
        }
        
        return urlRequest
    }
    
    private func getUrl(for request: APIRequest) -> URL? {
        return  URL(string: request.url + "/" + request.endPoint)
    }
    
    private func getEncodedDict(_ dict: [String: Any]) -> Data? {
        return try? JSONSerialization.data(
            withJSONObject: dict,
            options: []
        )
    }
}
