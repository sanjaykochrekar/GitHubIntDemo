//
//  GithubRepoUseCase.swift
//  GitHubIntDemo
//
//  Created by Sanju on 28/02/26.
//


protocol RepoUseCase {
    
    func getRepoList() async -> Result<[GitHubRepository], APIError>
}

final class GithubRepoUseCase: RepoUseCase {
    private let reppRepository: RepoRepository
    
    init(reppRepository: RepoRepository) {
        self.reppRepository = reppRepository
    }
    
    func getRepoList() async -> Result<[GitHubRepository], APIError> {
        return await reppRepository.fetchRepositories()
    }
}

