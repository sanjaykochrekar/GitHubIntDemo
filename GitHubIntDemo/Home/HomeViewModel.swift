//
//  HomeViewModel.swift
//  GitHubIntDemo
//
//  Created by Sanju on 28/02/26.
//

import Combine
import Foundation


enum HomeViewState: Equatable {
    case idle
    case loading
    case success
    case error(String)
    case empty
}


final class HomeViewModel {
    @Published private(set) var state: HomeViewState = .idle
    @Published private(set) var repos: [GitHubRepository] = []
    
    private let repoUseCase: RepoUseCase

    
    init(repoUseCase: RepoUseCase) {
        self.repoUseCase = repoUseCase
    }
    
    func fetchRepolist() async {
        self.state = .loading
        let result = await repoUseCase.getRepoList()
        
        if case .failure(let failure) = result {
            self.state = .error(failure.localizedDescription)
        } else if case .success(let repos) = result {
            self.repos = repos
            self.state = .success
        }
    }
}
