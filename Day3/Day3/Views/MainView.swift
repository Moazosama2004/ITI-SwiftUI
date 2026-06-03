//
//  MainView.swift
//  Day3
//
//  Created by Moaz on 03/06/2026.
//

import SwiftUI

struct MainView: View {
    @StateObject private var viewModel = FruitsViewModel()
    
    var body: some View {
        NavigationStack {
            VStack {
                HStack {
                    TextField("Enter fruit name", text: $viewModel.searchText)
                        .textFieldStyle(.roundedBorder)
                    Button("add") {
                        viewModel.addFruit()
                    }.buttonStyle(BorderlessButtonStyle())
                }
                
                List(viewModel.getFruits()) { fruit in
                    FruitRow(fruit: fruit)
                }.listRowSpacing(8)
            }
            .padding()
            .navigationTitle("Fruits")
        }
    }
}

#Preview {
    MainView()
}
