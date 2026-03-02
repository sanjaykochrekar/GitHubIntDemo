//
//  ControllerFactory.swift
//  GitHubIntDemo
//
//  Created by Sanju on 02/03/26.
//

import UIKit

protocol ViewControllerFactory {
    func makeHomeViewController() -> HomeViewController
    func makeRepoDetailViewController(for repo: GitHubRepository) -> RepoDetailsViewController
}


final class OnboardingFactory: ViewControllerFactory {
    func makeHomeViewController() -> HomeViewController {
        let gitHubRepo = GithubRepoRepository(
            networkService: MainNetworkService
                .shared)
        let repoUseCase = GithubRepoUseCase(reppRepository: gitHubRepo)
        let viewModel: HomeViewModel = HomeViewModel(repoUseCase: repoUseCase)
        let homeViewController = HomeViewController(viewModel: viewModel)
        return homeViewController
    }

    func makeRepoDetailViewController(for repo: GitHubRepository) -> RepoDetailsViewController {
        let viewModel: RepoDetailsViewModel = RepoDetailsViewModel(repo)
        
        let viewControler: RepoDetailsViewController = RepoDetailsViewController(
            viewModel: viewModel
        )
        return viewControler
    }
}
