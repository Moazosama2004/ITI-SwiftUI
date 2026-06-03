//
//  FruitRow.swift
//  Day3
//
//  Created by Moaz on 03/06/2026.
//

import SwiftUI

struct FruitRow: View {
    @ObservedObject var viewModel: FruitsViewModel
    let fruit: Fruit
    
    init(fruit: Fruit) {
        self.fruit = fruit
        self.viewModel = FruitsViewModel()
    }
    
    var body: some View {
        Label(fruit.name, systemImage: "leaf.fill")
    }
}

//#Preview {
////    FruitRow()
//}
