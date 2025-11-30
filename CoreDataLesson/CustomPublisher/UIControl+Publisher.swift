//
//  UIControl+Publisher.swift
//  CombineLesson
//
//  Created by Kuanysh Yabekov on 15.11.2025.
//

import Combine
import UIKit

extension UIControl {
    func uiPublisher(for event: Event) -> UIKitPublisher {
        UIKitPublisher(control: self, event: event)
    }
}
