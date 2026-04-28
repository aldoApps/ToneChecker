//
//  ResultStore.swift
//  ToneCheck1
//
//  Created by Ismoilov Abdullokh on 07/04/26.
//

import SwiftUI
import UIKit
import Combine

struct SavedItem: Identifiable {
    let id = UUID()
    let image: UIImage
    let color: Color
}


class ResultStore: ObservableObject {
    
    @Published var items: [SavedItem] = []
    
    func add(image: UIImage, color: Color) {
        items.append(SavedItem(image: image, color: color))
    }
    
    func deleteAll() {
        items.removeAll()
    }
}
