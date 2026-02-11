//
//  ProfileView.swift
//  Foodie
//
//  Profile/Settings screen
//

import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("About")
                    .font(.monospacedHeadline)) {
                    HStack {
                        Image(systemName: "info.circle")
                        Text("Version")
                            .font(.monospacedBody)
                        Spacer()
                        Text("1.0.0")
                            .font(.monospacedBody)
                            .foregroundColor(.secondary)
                    }
                    
                    HStack {
                        Image(systemName: "heart.fill")
                        Text("Made with ❤️")
                            .font(.monospacedBody)
                    }
                }
                
                Section(header: Text("Settings")
                    .font(.monospacedHeadline)) {
                    HStack {
                        Image(systemName: "bell")
                        Text("Notifications")
                            .font(.monospacedBody)
                        Spacer()
                        Image(systemName: "chevron.right")
                            .foregroundColor(.secondary)
                            .font(.monospacedCaption)
                    }
                    
                    HStack {
                        Image(systemName: "moon")
                        Text("Dark Mode")
                            .font(.monospacedBody)
                        Spacer()
                        Text("System")
                            .font(.monospacedBody)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .navigationTitle("Profile")
            .font(.monospacedHeadline)
            .appBackground()
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    ProfileView()
}

