//
//  User.swift
//  Day4
//
//  Created by Moaz on 03/06/2026.
//

import Foundation
import SwiftData

@Model
class User : Codable , Identifiable {
    @Attribute(.unique) let id : Int
    let firstName: String
    let lastName: String
    let maidenName: String?
    let age: Int
    let email: String
    let phone: String
    let username: String
    let image: String
    
    init(id: Int, firstName: String, lastName: String, maidenName: String?, age: Int, email: String, phone: String, username: String, image: String) {
        self.id = id
        self.firstName = firstName
        self.lastName = lastName
        self.maidenName = maidenName
        self.age = age
        self.email = email
        self.phone = phone
        self.username = username
        self.image = image
    }
    
    enum CodingKeys: String, CodingKey {
           case id, firstName, lastName, maidenName
           case age, email, phone, username, image
       }

   required init(from decoder: Decoder) throws {
       let container = try decoder.container(keyedBy: CodingKeys.self)
       id        = try container.decode(Int.self,    forKey: .id)
       firstName = try container.decode(String.self, forKey: .firstName)
       lastName  = try container.decode(String.self, forKey: .lastName)
       maidenName = try container.decodeIfPresent(String.self, forKey: .maidenName)
       age       = try container.decode(Int.self,    forKey: .age)
       email     = try container.decode(String.self, forKey: .email)
       phone     = try container.decode(String.self, forKey: .phone)
       username  = try container.decode(String.self, forKey: .username)
       image     = try container.decode(String.self, forKey: .image)
   }

   func encode(to encoder: Encoder) throws {
       var container = encoder.container(keyedBy: CodingKeys.self)
       try container.encode(id,        forKey: .id)
       try container.encode(firstName, forKey: .firstName)
       try container.encode(lastName,  forKey: .lastName)
       try container.encodeIfPresent(maidenName, forKey: .maidenName)
       try container.encode(age,       forKey: .age)
       try container.encode(email,     forKey: .email)
       try container.encode(phone,     forKey: .phone)
       try container.encode(username,  forKey: .username)
       try container.encode(image,     forKey: .image)
   }
}
