//
//  RepoListRequest.swift
//  GitHubIntDemo
//
//  Created by Sanju on 01/03/26.
//



struct RepoListRequest: APIRequest {
    var url: String = "https://api.github.com"
    var endPoint: String = "orgs/square/repos"
}
