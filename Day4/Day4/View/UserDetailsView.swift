//
//  UserDetailsView.swift
//  Day4
//
//  Created by Moaz on 03/06/2026.
//

import SwiftUI

struct UserDetailsView: View {
    let user: User

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {

                ZStack(alignment: .bottom) {
                    Rectangle()
                        .fill(Color.blue.gradient)
                        .frame(height: 200)

                    AsyncImage(url: URL(string: user.image)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        Image(systemName: "person.fill")
                            .resizable()
                            .scaledToFit()
                            .foregroundStyle(.white.opacity(0.6))
                            .padding(24)
                    }
                    .frame(width: 110, height: 110)
                    .background(Color(.systemGray5))
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white, lineWidth: 4))
                    .shadow(radius: 6)
                    .offset(y: 55)
                }

                VStack(spacing: 4) {
                    Text("\(user.firstName) \(user.lastName)")
                        .font(.title2)
                        .fontWeight(.bold)

                    if let maiden = user.maidenName {
                        Text("(\(maiden))")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }

                    Text("@\(user.username)")
                        .font(.subheadline)
                        .foregroundStyle(.blue)
                }
                .padding(.top, 64)
                .padding(.bottom, 24)

                VStack(spacing: 12) {
                    InfoSection(title: "Personal") {
                        InfoRow(icon: "number", label: "ID", value: "\(user.id)")
                        InfoRow(icon: "person.crop.circle", label: "Age", value: "\(user.age)")
                    }

                    InfoSection(title: "Contact") {
                        InfoRow(icon: "envelope.fill", label: "Email", value: user.email)
                        InfoRow(icon: "phone.fill", label: "Phone", value: user.phone)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom, 32)
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationBarTitleDisplayMode(.inline)
//        .navigationBarBackButtonHidden(true)
    }
}


struct InfoSection<Content: View>: View {
    let title: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title)
                .font(.footnote)
                .fontWeight(.semibold)
                .foregroundStyle(.secondary)
                .padding(.horizontal, 16)
                .padding(.bottom, 8)

            VStack(spacing: 0) {
                content
            }
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

struct InfoRow: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundStyle(.blue)
                .frame(width: 20)

            Text(label)
                .foregroundStyle(.secondary)

            Spacer()

            Text(value)
                .foregroundStyle(.primary)
                .multilineTextAlignment(.trailing)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .overlay(alignment: .bottom) {
            Divider().padding(.leading, 48)
        }
    }
}

#Preview {
    NavigationStack {
        UserDetailsView(user: User(
            id: 1,
            firstName: "Moaz",
            lastName: "Ahmed",
            maidenName: "Ali",
            age: 25,
            email: "moaz@example.com",
            phone: "+20 100 000 0000",
            username: "moaz_dev",
            image: "https://dummyjson.com/icon/emmaj/128"
        ))
    }
}
