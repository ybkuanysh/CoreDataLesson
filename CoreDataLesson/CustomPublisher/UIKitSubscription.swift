//
//  UIKitSubscription.swift
//  CombineLesson
//
//  Created by Kuanysh Yabekov on 15.11.2025.
//

import Combine
import UIKit

class UIKitSubscription<SubType: Subscriber>: Subscription where SubType.Input == UIControl {
    private var subscriber: SubType? = nil
    private var control: UIControl
    
    init(subscriber: SubType? = nil, control: UIControl, event: UIControl.Event) {
        self.subscriber = subscriber
        self.control = control
        self.control.addTarget(self, action: #selector(handleEvent), for: event)
    }
    
    func request(_ demand: Subscribers.Demand) {}
    func cancel() { subscriber = nil }
    
    @objc private func handleEvent() {
        _ = subscriber?.receive(control)
    }
}
