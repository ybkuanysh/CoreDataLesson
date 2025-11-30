//
//  UIKitPublisher.swift
//  CombineLesson
//
//  Created by Kuanysh Yabekov on 15.11.2025.
//

import Combine
import UIKit

class UIKitPublisher: Publisher {
    typealias Output = UIControl
    typealias Failure = Never
    
    let control: UIControl
    let event: UIControl.Event
    
    init(control: UIControl, event: UIControl.Event) {
        self.control = control
        self.event = event
    }
    
    func receive<S>(subscriber: S) where S : Subscriber, Never == S.Failure, UIControl == S.Input {
        let subscription = UIKitSubscription(subscriber: subscriber, control: control, event: event)
        subscriber.receive(subscription: subscription)
    }
}
