//
//  ApiService.swift
//  Day4
//
//  Created by Moaz on 03/06/2026.
//

import Foundation

final class ApiService {
    static func fetchUsers(endpoint : EndPoint) async throws -> [User]{
        guard let url = URL(string: endpoint.baseUrl + endpoint.path) else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = endpoint.method.uppercased()
        
        let (data , _) = try await URLSession.shared.data(for: request)
        let response = try JSONDecoder().decode(UserResponse.self, from: data)
        let users = response.users
        return users
    }
}


protocol EndPoint {
    var baseUrl : String {get}
    var path : String {get}
    var method : String {get}
}

enum UserEndPoint : EndPoint {
    case getUsers
    
    var baseUrl: String {"https://dummyjson.com"}
    
    var path: String {"/users"}
    
    var method: String {"GET"}
}
