//
//  TabView.swift
//  ToneCheck1
//
//  Created by Ismoilov Abdullokh on 07/04/26.
//

import SwiftUI
import UIKit

struct MainTabView: View {
    
    @StateObject private var store = ResultStore()
    
    var body: some View {
            TabView {
                
                Text("Hello")
                    .tabItem {
                        Label("Home", systemImage: "house")
                    }
                    .tag(0)
                
                MainView()
                    .tabItem {
                        Label("Camera", systemImage: "camera")
                    }
                    .tag(1)
                
                ResultPageView()
                    .tabItem {
                        Label("Results", systemImage: "folder")
                    }
                    .tag(2)
            }
            .environmentObject(store)
    }
}

#Preview {
    MainTabView()
}
