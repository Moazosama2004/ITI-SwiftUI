//
//  UsersViewModel.swift
//  Day4
//
//  Created by Moaz on 03/06/2026.
//

import Foundation
import SwiftData
import Combine

@MainActor
class UsersViewModel : ObservableObject {
    @Published var users: [User] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    @Published var showDeleteAlert : Bool = false
    @Published var isLongPressing: Bool = false
    @Published var userToDelete: User?
    var isMainView = true
    
    private let context: ModelContext
    
    init(context: ModelContext) {
            self.context = context
    }
    
    func fetchUsers() async {
       isLoading = true
       do {
           let fetched = try await ApiService.fetchUsers(endpoint: UserEndPoint.getUsers)
           for user in fetched {
               context.insert(user)
           }
           try context.save()
           loadLocalUsers()
       } catch {
           loadLocalUsers()
           errorMessage = error.localizedDescription
       }
       isLoading = false
   }
    
    func loadLocalUsers() {
        let descriptor = FetchDescriptor<User>()
        users = (try? context.fetch(descriptor)) ?? []
    }

    func delete(_ user: User) {
        context.delete(user)
        try? context.save()
        loadLocalUsers()
    }
}
