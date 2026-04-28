//
//  CameraView.swift
//  ToneCheck1
//
//  Created by Ismoilov Abdullokh on 02/04/26.
//

import SwiftUI
import AVFoundation
import Combine

struct CameraView: UIViewRepresentable {
    @StateObject var camera = CameraManager()
    let session: AVCaptureSession

    func makeUIView(context: Context) -> UIView {
        let view = UIView(frame: .zero)
        
        let previewLayer = AVCaptureVideoPreviewLayer(session: session)
        previewLayer.videoGravity = .resizeAspectFill
        previewLayer.frame = UIScreen.main.bounds
        
        view.layer.addSublayer(previewLayer)
        return view
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}
