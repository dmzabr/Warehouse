//
//  EndpointProtocol.swift
//  lesson-requests
//
//  Created by Дмитрий on 13.07.2026.
//

import Foundation

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case delete = "DELETE"
}

protocol EndpointProtocol {
    associatedtype Response: Decodable
    
    var baseURL: URL {get}
    var path: String {get}
    var method: HTTPMethod {get}
    var headers: [String: String] {get}
}

extension EndpointProtocol {
    var headeres: [String: String] {return [:] }
}
