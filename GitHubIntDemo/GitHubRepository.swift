//
//  GitHubRepository.swift
//  GitHubIntDemo
//
//  Created by Sanju on 27/02/26.
//


import Foundation


nonisolated
class GitHubRepository: Codable {
    let id: Int
    let nodeID: String
    let name: String
    let fullName: String
    let isPrivate: Bool
    let owner: GitHubOwner
    let htmlURL: String
    let description: String?
    let isFork: Bool
    let url: String?
    let createdAt: String
    let updatedAt: String
    let pushedAt: String
    let homepage: String?
    let size: Int
    let stargazersCount: Int
    let watchersCount: Int
    let language: String?
    let hasIssues: Bool
    let hasProjects: Bool
    let hasDownloads: Bool
    let hasWiki: Bool
    let hasPages: Bool
    let forksCount: Int
    let isArchived: Bool
    let isDisabled: Bool
    let openIssuesCount: Int
    let license: GitHubLicense?
    let allowForking: Bool
    let isTemplate: Bool
    let visibility: String
    let defaultBranch: String
    let permissions: GitHubPermissions

    enum CodingKeys: String, CodingKey {
        case id, name, url, description, size, visibility, permissions, license
        case nodeID = "node_id"
        case fullName = "full_name"
        case isPrivate = "private"
        case owner
        case htmlURL = "html_url"
        case isFork = "fork"
        case createdAt = "created_at"
        case updatedAt = "updated_at"
        case pushedAt = "pushed_at"
        case homepage
        case stargazersCount = "stargazers_count"
        case watchersCount = "watchers_count"
        case language
        case hasIssues = "has_issues"
        case hasProjects = "has_projects"
        case hasDownloads = "has_downloads"
        case hasWiki = "has_wiki"
        case hasPages = "has_pages"
        case forksCount = "forks_count"
        case isArchived = "archived"
        case isDisabled = "disabled"
        case openIssuesCount = "open_issues_count"
        case allowForking = "allow_forking"
        case isTemplate = "is_template"
        case defaultBranch = "default_branch"
    }
}

class GitHubOwner: Codable {
    let login: String
    let id: Int
    let nodeID: String
    let avatarURL: String
    let url: String?
    let htmlURL: String
    let type: String
    let siteAdmin: Bool

    enum CodingKeys: String, CodingKey {
        case login, id, url, type
        case nodeID = "node_id"
        case avatarURL = "avatar_url"
        case htmlURL = "html_url"
        case siteAdmin = "site_admin"
    }
}

class GitHubPermissions: Codable {
    let admin: Bool
    let maintain: Bool
    let push: Bool
    let triage: Bool
    let pull: Bool

    enum CodingKeys: String, CodingKey {
        case admin, maintain, push, triage, pull
    }
}


nonisolated
struct GitHubLicense: Codable {
    let key: String
    let name: String
    let spdxId: String
    let url: String?
    let nodeId: String
    
    enum CodingKeys: String, CodingKey {
        case key, name, url
        case spdxId = "spdx_id"
        case nodeId = "node_id"
    }
}
