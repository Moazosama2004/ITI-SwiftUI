//
//  UsersView.swift
//  Day4
//
//  Created by Moaz on 03/06/2026.
//

import SwiftUI

struct UsersView: View {
    @StateObject var viewModel: UsersViewModel
    
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                ZStack {	
                    LazyVGrid(columns: columns , spacing: 16.0) {
                        ForEach(viewModel.users) { user in
                            NavigationLink {
                                UserDetailsView(user: user)
                            } label: {
                                UserCard(user: user)
                            }.simultaneousGesture(
                                LongPressGesture().onEnded { _ in
                                    viewModel.isLongPressing = true
                                    viewModel.userToDelete = user
                                    viewModel.showDeleteAlert = true
                                }
                            ).simultaneousGesture(
                                TapGesture().onEnded {
                                    if viewModel.isLongPressing {
                                        viewModel.isLongPressing = false
                                    }
                                }
                            )
                        }
                    }.alert("Delete User", isPresented: $viewModel.showDeleteAlert, presenting: viewModel.userToDelete) { user in
                        Button("Delete", role: .destructive) {
                            viewModel.delete(user)
                        }
                        Button("Cancel", role: .cancel) {
                            viewModel.showDeleteAlert = false
                        }
                    } message: { user in
                        Text("Are you sure you want to delete \(user.firstName)?")
                    }
                    .task {
                        await viewModel.fetchUsers()
                    }
                    
                    if viewModel.isLoading {
                        ProgressView("Loading..")
                    }
                }
            } // ScrollView
            .scrollIndicators(.hidden)
            .navigationTitle("Users")
            .navigationBarTitleDisplayMode(.large)
        } // NavigationStack
        .padding()

    }
}

//#Preview {
//    UsersView(viewModel: UsersViewModel(context: ModelContext(.init(for: User.self))))
//}
