//
//  RepoDetailsView.swift
//  GitHubIntDemo
//
//  Created by Sanju on 01/03/26.
//

import SwiftUI


struct RepoDetailsView: View {
    
    @StateObject var viewModel: RepoDetailsViewModel
    
    init(viewModel: RepoDetailsViewModel) {
        self._viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        ScrollView {
            RepoHeader(
                avatar: URL(string: viewModel.repo.owner.avatarURL),
                fullName: viewModel.repo.fullName,
                repoLink: viewModel.repo.htmlURL
            )
            if let description = viewModel.repo.description {
                Text(description)
                    .font(.body)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
            }
            
            infoView
        }
        .navigationTitle("Detail")
    }
    
    private var infoView: some View {
        VStack {
            RepoInfo(
                title: "Open Issues",
                value: "\(viewModel.repo.openIssuesCount)"
            )
            RepoInfo(
                title: "Watchers",
                value: "\(viewModel.repo.watchersCount)"
            )
            
            RepoInfo(
                title: "Forks",
                value: "\(viewModel.repo.forksCount)"
            )
            
            RepoInfo(
                title: "Visibility",
                value: "\(viewModel.repo.visibility)"
            )
        }
        .padding()
        .background(.gray.opacity(0.3))
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .padding()
    }
}

struct RepoInfo: View {
    private let title: String
    private let value: String
    
    init(title: String, value: String) {
        self.title = title
        self.value = value
    }
    var body: some View {
        HStack {
            Text(title)
            Rectangle()
                .fill(.gray.opacity(0.5))
                .frame(height: 1)
                
            Text(value)
        }
    }
}

struct RepoHeader: View {
    let avatar: URL?
    let fullName: String
    let repoLink: String
    
    init(avatar: URL?, fullName: String, repoLink: String) {
        self.avatar = avatar
        self.fullName = fullName
        self.repoLink = repoLink
    }
    
    var body: some View {
        HStack {
            AsyncImage(
                url: avatar
            ) { image in
                image.image?.resizable()
                    .frame(width: 42, height: 42)
            }
            Text("[\(fullName)](\(repoLink))")
                .font(.title)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
    }
}
