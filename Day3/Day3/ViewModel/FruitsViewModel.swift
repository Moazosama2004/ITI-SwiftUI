//
//  FruitsViewModel.swift
//  Day3
//
//  Created by Moaz on 03/06/2026.
//

import Foundation


class FruitsViewModel : ObservableObject {
    @Published var searchText : String = ""
    @Published private var fruits = [Fruit]()
    
    func addFruit() {
        guard !searchText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {return}
        fruits.append(Fruit(name: searchText))
        searchText = ""
    }
    
    func getFruits() -> [Fruit] {
        return fruits
    }
}

