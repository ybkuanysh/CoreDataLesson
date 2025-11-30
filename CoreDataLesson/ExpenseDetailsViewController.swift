//
//  ExpenseDetailsViewController.swift
//  CoreDataLesson
//
//  Created by Kuanysh Yabekov on 29.11.2025.
//

import UIKit

class ExpenseDetailsViewController: UIViewController {
    
    var expense: TableExpense
    
    init(expense: TableExpense) {
        self.expense = expense
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }
    
    private func setupView() {
        view.backgroundColor = .systemBackground
        let title = UILabel()
        title.text = expense.name
        title.font = .systemFont(ofSize: 32, weight: .semibold)
        title.textAlignment = .center
        
        let subtitle = UILabel()
        subtitle.text = expense.category
        subtitle.textColor = .secondaryLabel
        subtitle.textAlignment = .center
        
        let stack = UIStackView(arrangedSubviews: [
            title,
            subtitle
        ])
        stack.axis = .vertical
        stack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
}

import SwiftUI
#Preview {
    UIViewControllerRepresenting {
        UINavigationController(
            rootViewController: ExpenseDetailsViewController(
                expense: .mock()[0])
        )
    }
}
