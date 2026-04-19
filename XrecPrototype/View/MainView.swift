//
//  MainView.swift
//  XrecPrototype
//
//  Created by Majirefy on 2025/1/5.
//

import SwiftUI

struct MainView: View {
    @State private var selectedTab = "Home"
    
    var body: some View {
        TabView(selection: $selectedTab) {
            Tab("Analyse", systemImage: "chart.dots.scatter", value: "Analyse") {
                AnalyseView()
                    .tabItem {
                        Label("Analyse", systemImage: "chart.dots.scatter")
                    }
            }
            Tab("Home", systemImage: "heart.rectangle", value: "Home") {
                HomeView()
                    .tabItem {
                        Label("Home", systemImage: "heart.rectangle")
                    }
            }
            Tab("Preferences", systemImage: "gear", value: "Preferences") {
                PreferencesView()
                    .tabItem {
                        Label("Preferences", systemImage: "gear")
                    }
            }
        }
    }
}

#Preview {
    MainView()
}

/// Placeholder view for Analyse tab
struct AnalyseView: View {
    var body: some View {
        NavigationStack {
            List {
                Text("Analytics coming soon...")
                    .foregroundStyle(.secondary)
            }
            .navigationTitle("Analyse")
        }
    }
}

/// Placeholder view for Preferences tab
struct PreferencesView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Settings") {
                    Toggle("Notifications", isOn: .constant(true))
                    Picker("Theme", selection: .constant("System")) {
                        Text("System").tag("System")
                        Text("Light").tag("Light")
                        Text("Dark").tag("Dark")
                    }
                }
                
                Section("About") {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text("1.0.0")
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .navigationTitle("Preferences")
        }
    }
}
