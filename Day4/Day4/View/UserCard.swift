//
//  Userscard.swift
//  Day4
//
//  Created by Moaz on 03/06/2026.
//

import SwiftUI

struct UserCard: View {
    let user : User
    
    var body: some View {
        VStack {
            AsyncImage(url: URL(string: "https://dummyjson.com/icon/emilys/128")) { image in
                image.resizable()
                    .scaledToFit()
            } placeholder: {
                ProgressView("Loading...")
            }
            
            Text("\(user.firstName) \(user.maidenName.first!).\(user.lastName)")

        }
        
        .padding()
    }
}

#Preview {
    UsersCard(user: User(id: 1, firstName: "Moaz", lastName: "Ahmed", maidenName: "Osama", age: 22, email: "moaz@gmail.com", phone: "+2001553850440", username: "moazosama", image: "https://dummyjson.com/icon/emilys/128"))
}
