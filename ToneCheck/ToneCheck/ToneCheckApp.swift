//
//  ToneCheck1App.swift
//  ToneCheck1
//
//  Created by Ismoilov Abdullokh on 02/04/26.
//

import SwiftUI

@main
struct ToneCheckApp: App {
    @StateObject private var store = ResultStore()
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                            MainTabView()
                        }
                        .environmentObject(store)
            
        }
    }
}
