//
//  palette.swift
//  ToneCheck1
//
//  Created by Ismoilov Abdullokh on 07/04/26.
//
import SwiftUI

struct ColorPaletteView: View {
    
    @Binding var selectedColor: Color
    @Binding var showPalette: Bool
    @Binding var currentIndex: Int
    
    let colors: [Color]
    
    var body: some View {
        ZStack {
            
            Color.black.opacity(0.3)
                .ignoresSafeArea()
                .onTapGesture {
                    close()
                }
            
            VStack {
                Spacer()
                
                VStack {
                    Text("Choose Color")
                    
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3)) {
                        ForEach(colors.indices, id: \.self) { index in
                            
                            RoundedRectangle(cornerRadius: 12)
                                .fill(colors[index])
                                .frame(height: 80)
                                .onTapGesture {
                                    currentIndex = index
                                    selectedColor = colors[index]
                                    close()
                                }
                        }
                    }
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(20)
            }
        }
    }
    
    func close() {
        withAnimation {
            showPalette = false
        }
    }
}
