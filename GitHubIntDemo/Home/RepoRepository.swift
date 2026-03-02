//
//  RepoRepository.swift
//  GitHubIntDemo
//
//  Created by Sanju on 28/02/26.
//



protocol RepoRepository {
    func fetchRepositories() async -> Result<[GitHubRepository], APIError>
}


final class GithubRepoRepository: RepoRepository {
    private let networkService: NetworkService
    
    init(networkService: NetworkService) {
        self.networkService = networkService
    }
    
    func fetchRepositories() async-> Result<[GitHubRepository], APIError> {
        let req: RepoListRequest = RepoListRequest()
        let result = await networkService.fetch(
            request: req,
            type: [GitHubRepository].self
        )
       
        return result
    }
    
}
