//
//  RepoDetailsViewModel.swift
//  GitHubIntDemo
//
//  Created by Sanju on 01/03/26.
//

import Combine


final class RepoDetailsViewModel: ObservableObject {
    let repo: GitHubRepository
    
    init(_ repo: GitHubRepository) {
        self.repo = repo
    }
}
