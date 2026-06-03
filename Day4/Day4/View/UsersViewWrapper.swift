//
//  UsersViewWrapper.swift
//  Day4
//
//  Created by Moaz on 03/06/2026.
//

import SwiftUI

struct UsersViewWrapper: View {
    @Environment(\.modelContext) private var context

    var body: some View {
        UsersView(viewModel: UsersViewModel(context: context))
    }
}
