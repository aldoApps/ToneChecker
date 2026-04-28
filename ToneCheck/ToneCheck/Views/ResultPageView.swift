//
//  ResultPageView.swift
//  ToneCheck1
//
//  Created by Ismoilov Abdullokh on 07/04/26.
//
import SwiftUI

struct ResultPageView: View {
    
    @EnvironmentObject var store: ResultStore
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                ForEach(store.items) { item in
                    
                    HStack {
                        Image(uiImage: item.image)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 80, height: 80)
                            .cornerRadius(10)
                        
                        Rectangle()
                            .fill(item.color)
                            .frame(height: 80)
                            .cornerRadius(10)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Results")
    }
}
#Preview {
    ResultPageView()
        .environmentObject(ResultStore())
}
