//
//  File.swift
//  CoreDataLesson
//
//  Created by Kuanysh Yabekov on 29.11.2025.
//

import SwiftUI

struct UIViewControllerRepresenting: UIViewControllerRepresentable {
    let base: UIViewController
    init(base: () -> UIViewController) {
        self.base = base()
    }

    func makeUIViewController(context: Context) -> some UIViewController {
        return base
    }
    func updateUIViewController(
        _ uiViewController: UIViewControllerType,
        context: Context
    ) {}
}
