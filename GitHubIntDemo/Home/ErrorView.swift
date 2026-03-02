//
//  ErrorView.swift
//  GitHubIntDemo
//
//  Created by Sanju on 01/03/26.
//

import UIKit


final class ErrorView: UIView {
    private let label = UILabel()
    private let retryButton = UIButton(type: .system)
    var onRetry: (() -> Void)?
    
    func configure(with message: String) {
        self.label.text = message
    }
}
