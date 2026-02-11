//
//  StartView.swift
//  Foodie
//
//  Launch/Onboarding entry screen
//

import SwiftUI

struct StartView: View {
    @Binding var hasStarted: Bool
    @State private var isRequestingPermission = false
    
    var body: some View {
        ZStack {
            Color.appCream
                .ignoresSafeArea(.all)
            
            VStack(spacing: 40) {
                Spacer()
                
                // TODO: Add emblem image placeholder here
                // Image("app-emblem")
                //     .resizable()
                //     .scaledToFit()
                //     .frame(width: 120, height: 120)
                
                // Placeholder for emblem
                Image(systemName: "frying.pan.fill")
                    .symbolEffect(.wiggle.counterClockwise.byLayer, options: .repeat(.continuous))
                    .font(.system(size: 80))
                    .foregroundColor(.purple)
                    .monospacedFont()
                
                // TODO: Purple "Start" button
                // Should navigate to main app experience
                Button(action: {
                    Task {
                        isRequestingPermission = true
                        await LocalNotificationService.shared.requestAuthorizationIfNeeded()
                        isRequestingPermission = false
                        hasStarted = true
                    }
                }) {
                    if isRequestingPermission {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else {
                        Text("Start")
                            .font(.monospacedTitle2)
                            .foregroundColor(.white)
                    }
                }
                .frame(maxWidth: 200)
                .padding()
                .background(Color.purple)
                .cornerRadius(12)
                .disabled(isRequestingPermission)
                .monospacedFont()
                
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    StartView(hasStarted: .constant(false))
}

