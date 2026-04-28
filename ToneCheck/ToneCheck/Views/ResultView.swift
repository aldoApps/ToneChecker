//
//  ResultView.swift
//  ToneCheck1
//
//  Created by Ismoilov Abdullokh on 02/04/26.
//

import SwiftUI
import UIKit
import CoreImage

struct ResultView: View {
    
    let image: UIImage
    let color: Color
    
    @EnvironmentObject var store: ResultStore
    
    @State private var goToResultPage = false
    
    var body: some View {
        VStack(spacing: 20) {
            
            Image(uiImage: image)
                .resizable()
                .scaledToFit()
                .frame(width: 150, height: 250)
            
            Rectangle()
                .fill(color)
                .frame(width: 150, height: 100)
            
            // ✅ Hidden NavigationLink trigger
            NavigationLink(
                destination: ResultPageView(),
                isActive: $goToResultPage
            ) {
                EmptyView()
            }
            
            Button("Save") {
                store.add(image: image, color: color)
                
                // ✅ Trigger navigation
                goToResultPage = true
            }
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}
extension UIImage {
    
    var averageColor: UIColor? {
        guard let inputImage = CIImage(image: self) else { return nil }
        
        let extentVector = CIVector(
            x: inputImage.extent.origin.x,
            y: inputImage.extent.origin.y,
            z: inputImage.extent.size.width,
            w: inputImage.extent.size.height
        )
        
        guard let filter = CIFilter(
            name: "CIAreaAverage",
            parameters: [
                kCIInputImageKey: inputImage,
                kCIInputExtentKey: extentVector
            ]
        ) else { return nil }
        
        guard let outputImage = filter.outputImage else { return nil }
        
        var bitmap = [UInt8](repeating: 0, count: 4)
        let context = CIContext()
        
        context.render(
            outputImage,
            toBitmap: &bitmap,
            rowBytes: 4,
            bounds: CGRect(x: 0, y: 0, width: 1, height: 1),
            format: .RGBA8,
            colorSpace: CGColorSpaceCreateDeviceRGB()
        )
        
        return UIColor(
            red: CGFloat(bitmap[0]) / 255,
            green: CGFloat(bitmap[1]) / 255,
            blue: CGFloat(bitmap[2]) / 255,
            alpha: 1
        )
    }
}
import UIKit

extension UIColor {
    
    func distance(to color: UIColor) -> CGFloat {
        
        var r1: CGFloat = 0, g1: CGFloat = 0, b1: CGFloat = 0, a1: CGFloat = 0
        var r2: CGFloat = 0, g2: CGFloat = 0, b2: CGFloat = 0, a2: CGFloat = 0
        
        // Safely extract RGB values
        guard self.getRed(&r1, green: &g1, blue: &b1, alpha: &a1),
              color.getRed(&r2, green: &g2, blue: &b2, alpha: &a2) else {
            return 1.0
        }
        
        let dr = r1 - r2
        let dg = g1 - g2
        let db = b1 - b2
        
        return sqrt(dr * dr + dg * dg + db * db)
    }
    
}
#Preview {
    ResultView(image: UIImage(systemName: "person")!, color: .red)
}

