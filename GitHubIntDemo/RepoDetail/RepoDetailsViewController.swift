//
//  RepoDetailsViewController.swift
//  GitHubIntDemo
//
//  Created by Sanju on 01/03/26.
//

import SwiftUI

// Using SwiftUI View here with UIHostingController to reduce the effort
// of building UIKit view and Also It simplifies the codebase
final class RepoDetailsViewController: UIHostingController<RepoDetailsView> {
    private let viewModel: RepoDetailsViewModel
    
    init(viewModel: RepoDetailsViewModel) {
        self.viewModel = viewModel
        let rootView = RepoDetailsView(viewModel: viewModel)
        super.init(rootView: rootView)
    }

    
    override func viewDidLoad() {
        super.viewDidLoad()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

