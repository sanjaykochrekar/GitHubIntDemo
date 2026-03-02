//
//  HomeViewController.swift
//  GitHubIntDemo
//
//  Created by Sanju on 27/02/26.
//

import UIKit
import Combine

final class HomeViewController: UIViewController {
    private var viewModel: HomeViewModel
    private var cancellables = Set<AnyCancellable>()
    weak var coordinatorDelegate: DetailCoordinatorDelegate?
    
    private var homeView: HomeView {
        return view as! HomeView
    }
    
    
    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func loadView() {
        view = HomeView()
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.title = "Repos"
        self.navigationController?.navigationBar.prefersLargeTitles = true
        homeView.tableView.dataSource = self
        homeView.tableView.delegate = self
        homeView.errorView.onRetry = { [weak self] in
            guard let self else { return }
            loadData()
        }
        bindViewModel()
        loadData()
    }
    
    private func loadData() {
        Task {
            await viewModel.fetchRepolist()
        }
    }
}

// MARK: Private methods
extension HomeViewController {
    private func bindViewModel() {
        viewModel.$state
            .receive(on: DispatchQueue.main)
            .sink { [weak self] state in
                self?.updateUI(for: state)
            }
            .store(in: &cancellables)
    }
    
    private func updateUI(for state: HomeViewState) {
        self.homeView.update(state)
    }
}


// MARK: UITableViewDataSource methods
extension HomeViewController: UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        self.viewModel.repos.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: GithubRepoTVCell.identifier
        ) as! GithubRepoTVCell
        
        let repo = viewModel.repos[indexPath.row]
        cell.configure(with: repo)
        return cell
    }

}

// MARK:  UITableViewDelegate methods
extension HomeViewController: UITableViewDelegate {
    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        let repo = viewModel.repos[indexPath.row]
        coordinatorDelegate?.showDetails(for: repo)
    }
}
