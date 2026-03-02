//
//  MainCoordinator.swift
//  GitHubIntDemo
//
//  Created by Sanju on 02/03/26.
//

import UIKit


protocol Coordinator: AnyObject {
    var navigationController: UINavigationController { get set }
    func start()
}

final class MainCoordinator: Coordinator, DetailCoordinatorDelegate {
    var navigationController: UINavigationController
    private let factory: ViewControllerFactory
    
    init(factory: ViewControllerFactory) {
        self.factory = factory
        let rootController = factory.makeHomeViewController()
        navigationController = UINavigationController(rootViewController: rootController)
        rootController.coordinatorDelegate = self
    }
    
    func start() {
        // Since its main Coordinator we do notthing here
        //
    }
    
    func showDetails(for repo: GitHubRepository) {
        let detailVC = factory.makeRepoDetailViewController(for: repo)
        navigationController.pushViewController(detailVC, animated: true)
    }
}

protocol DetailCoordinatorDelegate: AnyObject {
    func showDetails(for repo: GitHubRepository)
}
