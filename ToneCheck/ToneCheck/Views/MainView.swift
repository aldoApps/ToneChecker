//
//  MainView.swift
//  ToneCheck1
//
//  Created by Ismoilov Abdullokh on 02/04/26.
//
import SwiftUI
import AVFoundation
import UIKit

struct MainView: View {
    
    // MARK: - Camera
    @StateObject var camera = CameraManager()
    
    @State private var showPalette = false
    @State private var showResult = false
    @State private var capturedImage: UIImage?
    
    // MARK: - Swipe State
    @State private var currentIndex = 0
    @State private var selectedColor: Color = .red
    @State private var offset: CGFloat = 0
    
    // 🎨 Colors
    let paletteColors: [Color] = [
        Color(hex: "#FF6B6B"),
        Color(hex: "#FF9F43"),
        Color(hex: "#FFD93D"),
        Color(hex: "#6BCB77"),
        Color(hex: "#2EC4B6"),
        Color(hex: "#4D96FF"),
        Color(hex: "#3A86FF"),
        Color(hex: "#8338EC"),
        Color(hex: "#F72585"),
        Color(hex: "#B5838D"),
        Color(hex: "#6D6875"),
        Color(hex: "#22223B")
    ]
    
    var body: some View {
        ZStack {
            
            // 📷 Camera
            CameraView(session: camera.session)
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                // 🎴 Tinder-style cards
                ZStack {
                    ForEach(0..<3, id: \.self) { i in
                        
                        let index = (currentIndex + i) % paletteColors.count
                        
                        RoundedRectangle(cornerRadius: 16)
                            .fill(paletteColors[index])
                            .frame(width: 300, height: 200)
                            .offset(
                                x: i == 0 ? offset : 0,
                                y: CGFloat(i * 8)
                            )
                            .scaleEffect(i == 0 ? 1 : 0.95)
                            .opacity(i == 0 ? 1 : 0.6)
                            .zIndex(Double(3 - i)) // 🔥 FIX stacking order
                    }
                }
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            offset = value.translation.width
                        }
                        .onEnded { value in
                            
                            let threshold: CGFloat = 80
                            
                            if value.translation.width < -threshold {
                                nextColor()
                            } else if value.translation.width > threshold {
                                previousColor()
                            }
                            
                            withAnimation(.spring()) {
                                offset = 0
                            }
                        }
                )
                .padding(.bottom, 20)
                
                // 🎛 Bottom Controls
                HStack(spacing: 40) {
                    
                    // 🎨 Palette button
                    Button {
                        withAnimation {
                            showPalette.toggle()
                        }
                    } label: {
                        Image(systemName: "square.grid.3x3.fill")
                            .font(.system(size: 28))
                            .foregroundStyle(.white)
                            .padding()
                            .background(Color.black.opacity(0.5))
                            .clipShape(Circle())
                    }
                    
                    // 📸 Capture
                    Button {
                        camera.capturePhoto()
                    } label: {
                        Image(systemName: "camera.fill")
                            .font(.system(size: 36))
                            .foregroundStyle(.white)
                            .padding()
                            .background(Color.black.opacity(0.5))
                            .clipShape(Circle())
                    }
                    Button {
                        camera.switchCamera()
                    } label: {
                        Image(systemName: "arrow.triangle.2.circlepath.camera")
                            .font(.system(size: 26))
                            .foregroundStyle(.white)
                            .padding()
                            .background(Color.black.opacity(0.5))
                            .clipShape(Circle())
                    }
                }
                .padding(.bottom, 30)
            }
            
            // 🎨 Palette Overlay
            if showPalette {
                ColorPaletteView(
                    selectedColor: $selectedColor,
                    showPalette: $showPalette,
                    currentIndex: $currentIndex,
                    colors: paletteColors
                )
                .zIndex(1)
            }
        }
        
        // 📸 Capture → Result
        .onReceive(camera.$capturedImage) { image in
            if let img = image {
                capturedImage = img
                showResult = true
            }
        }
        
        .fullScreenCover(isPresented: $showResult) {
            if let image = capturedImage {
                ResultView(image: image, color: selectedColor)
            }
        }
    }
    
    // MARK: - Infinite Loop Logic
    
    func nextColor() {
        currentIndex = (currentIndex + 1) % paletteColors.count
        selectedColor = paletteColors[currentIndex]
    }
    
    func previousColor() {
        currentIndex = (currentIndex - 1 + paletteColors.count) % paletteColors.count
        selectedColor = paletteColors[currentIndex]
    }
}
extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        
        let r, g, b: UInt64
        switch hex.count {
        case 6:
            (r, g, b) = (int >> 16, int >> 8 & 0xFF, int & 0xFF)
        default:
            (r, g, b) = (255, 255, 255)
        }
        
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue: Double(b) / 255,
            opacity: 1
        )
    }
}
#Preview {
    MainView()
}
