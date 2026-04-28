//
//  CameraManager.swift
//  ToneCheck1
//
//  Created by Ismoilov Abdullokh on 02/04/26.
//

import Foundation
import AVFoundation
import Combine
import UIKit

class CameraManager: NSObject, ObservableObject, AVCapturePhotoCaptureDelegate {
    
    let session = AVCaptureSession()
    let photoOutput = AVCapturePhotoOutput()
    
    private var currentPosition: AVCaptureDevice.Position = .back
    
    @Published var capturedImage: UIImage?
    
    override init() {
        super.init()
        setupCamera(position: currentPosition)
    }
    
    // MARK: - Setup Camera
    func setupCamera(position: AVCaptureDevice.Position) {
        session.beginConfiguration()
        
        // Remove existing inputs
        session.inputs.forEach { session.removeInput($0) }
        
        guard let device = getDevice(position: position),
              let input = try? AVCaptureDeviceInput(device: device),
              session.canAddInput(input) else { return }
        
        session.addInput(input)
        
        if session.canAddOutput(photoOutput) {
            session.addOutput(photoOutput)
        }
        
        session.commitConfiguration()
        
        DispatchQueue.global(qos: .userInitiated).async {
            if !self.session.isRunning {
                self.session.startRunning()
            }
        }
    }
    
    // MARK: - Get Camera Device
    private func getDevice(position: AVCaptureDevice.Position) -> AVCaptureDevice? {
        let devices = AVCaptureDevice.DiscoverySession(
            deviceTypes: [.builtInWideAngleCamera],
            mediaType: .video,
            position: .unspecified
        ).devices
        
        return devices.first { $0.position == position }
    }
    
    // MARK: - Switch Camera
    func switchCamera() {
        currentPosition = (currentPosition == .back) ? .front : .back
        setupCamera(position: currentPosition)
    }
    
    // MARK: - Capture Photo
    func capturePhoto() {
        let settings = AVCapturePhotoSettings()
        photoOutput.capturePhoto(with: settings, delegate: self)
    }
    
    func photoOutput(_ output: AVCapturePhotoOutput,
                     didFinishProcessingPhoto photo: AVCapturePhoto,
                     error: Error?) {
        
        guard let data = photo.fileDataRepresentation(),
              let image = UIImage(data: data) else { return }
        
        DispatchQueue.main.async {
            self.capturedImage = image
            print("📸 capturedImage updated")
        }
    }
}
