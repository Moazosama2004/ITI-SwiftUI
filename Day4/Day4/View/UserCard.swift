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
            AsyncImage(url: URL(string: user.image)) { image in
                image.resizable()
                    .scaledToFit()
            } placeholder: {
                Image(systemName: "person.fill")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(.white.opacity(0.6))
                    .padding(24)
            }
            
            Text("\(user.firstName) \(user.maidenName?.first ?? " ").\(user.lastName)")

        }
        .padding()
        .overlay(RoundedRectangle(cornerRadius: 16.0).stroke(Color.white, lineWidth: 4))
        .background {
            RoundedRectangle(cornerRadius: 16.0)
                .fill(.white.gradient)
        }
        
    }
}

#Preview {
    UserCard(user: User(id: 1, firstName: "Moaz", lastName: "Ahmed", maidenName: "Osama", age: 22, email: "moaz@gmail.com", phone: "+2001553850440", username: "moazosama", image: "https://dummyjson.com/icon/emilys/128"))
}
