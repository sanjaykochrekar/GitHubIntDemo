//
//  HomeView.swift
//  GitHubIntDemo
//
//  Created by Sanju on 27/02/26.
//

import UIKit


final class HomeView: UIView {
    
    var tableView: UITableView = {
        let tableView: UITableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.contentInsetAdjustmentBehavior = .always
        return tableView
    }()
    
    private let loader: UIActivityIndicatorView = {
        let indicator = UIActivityIndicatorView(style: .large)
        indicator.color = .systemGray
        indicator.hidesWhenStopped = true
        indicator.translatesAutoresizingMaskIntoConstraints = false
        return indicator
    }()
    
    var errorView: ErrorView = {
        let errorView: ErrorView = ErrorView()
        errorView.translatesAutoresizingMaskIntoConstraints = false
        return errorView
    }()
    
    init() {
        super.init(frame: .zero)
        setup()
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    private func setup() {
        addSubview(tableView)
        addSubview(loader)
        addSubview(errorView)
        
        NSLayoutConstraint.activate([
            tableView.topAnchor
                .constraint(equalTo: topAnchor),
            tableView.leadingAnchor
                .constraint(equalTo: leadingAnchor),
            tableView.trailingAnchor
                .constraint(equalTo: trailingAnchor),
            tableView.bottomAnchor
                .constraint(equalTo: bottomAnchor),
            
            loader.centerXAnchor.constraint(equalTo: centerXAnchor),
            loader.centerYAnchor.constraint(equalTo: centerYAnchor),
            
            
            errorView.topAnchor
                .constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            errorView.leadingAnchor
                .constraint(equalTo: safeAreaLayoutGuide.leadingAnchor),
            errorView.trailingAnchor
                .constraint(equalTo: safeAreaLayoutGuide.trailingAnchor),
            errorView.bottomAnchor
                .constraint(equalTo: safeAreaLayoutGuide.bottomAnchor),
        ])
        
        tableView
            .register(
                GithubRepoTVCell.self,
                forCellReuseIdentifier: GithubRepoTVCell.identifier
            )
    }
    
    func update(_ state: HomeViewState) {
        switch state {
            case .idle:
                // TODO: need to handle idle state here
                break
            case .loading:
                self.tableView.isHidden = true
                self.loader.isHidden = false
                self.errorView.isHidden = true
            case .success:
                self.tableView.isHidden = false
                self.loader.isHidden = true
                self.errorView.isHidden = true
                self.tableView.reloadData()
            case .error(let errorMessage):
                self.tableView.isHidden = true
                self.loader.isHidden = true
                self.errorView.isHidden = false
                self.errorView.configure(with: errorMessage)
            case .empty:
                // TODO: need to handle empty state here
                self.tableView.isHidden = true
                self.loader.isHidden = true
                self.errorView.isHidden = false
                self.errorView.configure(with: "Notthing here")
        }
    }
    
}
