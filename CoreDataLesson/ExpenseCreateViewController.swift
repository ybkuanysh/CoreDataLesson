//
//  ExpenseCreateViewController.swift
//  CoreDataLesson
//
//  Created by Kuanysh Yabekov on 29.11.2025.
//

import SwiftUI
import UIKit

class ExpenseCreateViewController: UIViewController {

    let completionHandler: (TableExpense) -> Void
    var tableExpense: TableExpense

    init(handler: @escaping (TableExpense) -> Void) {
        self.completionHandler = handler
        self.tableExpense = TableExpense()
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func textField(_ placeholder: String, withTag tag: Int? = nil)
        -> UITextField
    {
        let field = UITextField()
        field.placeholder = placeholder
        field.borderStyle = .roundedRect
        field.delegate = self
        if let tag { field.tag = tag }
        return field
    }
    lazy var nameField = textField("Название", withTag: 1)
    lazy var categoryField = textField("Категория", withTag: 2)
    lazy var testField1 = textField("Тест 1", withTag: 3)
    lazy var testField2 = textField("Тест 2", withTag: 4)
    lazy var testField3 = textField("Тест 3", withTag: 5)
    lazy var testField4 = textField("Тест 4", withTag: 6)
    lazy var testField5 = textField("Тест 5", withTag: 7)
    lazy var testField6 = textField("Тест 6", withTag: 8)
    lazy var testField7 = textField("Тест 7", withTag: 9)
    lazy var testField8 = textField("Тест 8", withTag: 10)
    lazy var testField9 = textField("Тест 9", withTag: 11)
    lazy var testField10 = textField("Тест 10", withTag: 12)
    lazy var testField11 = textField("Тест 11", withTag: 13)

    lazy var scrollView: UIScrollView = {
        let scrollview = UIScrollView()
        scrollview.translatesAutoresizingMaskIntoConstraints = false
        scrollview.backgroundColor = .systemBlue
        return scrollview
    }()

    lazy var stack = {
        let stack = UIStackView(arrangedSubviews: [
            nameField,
            categoryField,
            testField1,
            testField2,
            testField3,
            testField4,
            testField5,
            testField6,
            testField7,
            testField8,
            testField9,
            testField10,
            testField11,
        ])
        stack.axis = .vertical
        stack.spacing = 16
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }

    @objc func keyboardWillHide(_ notification: Notification) {
        scrollView.contentInset = .zero
        scrollView.scrollIndicatorInsets = .zero
    }

    @objc func keyboardWasShown(_ notification: Notification) {
        guard let info = notification.userInfo else { return }
        var kbSizeNotSafe = (info[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect)
        kbSizeNotSafe?.size.height -= view.safeAreaInsets.bottom
        guard let kbSize = kbSizeNotSafe else { return }
        
        scrollView.contentInset.bottom = kbSize.height
        scrollView.verticalScrollIndicatorInsets.bottom = kbSize.height
        
        let activeField = stack.arrangedSubviews.first { $0.isFirstResponder } as? UITextField
        guard let activeField else { return }

        var aRect = scrollView.frame
        
        aRect.size.height -= kbSize.height
        let activeOrigin = view.convert(activeField.frame, from: stack)

        if  activeOrigin.maxY > aRect.maxY {
            let computedY =
            scrollView.contentOffset.y + (activeOrigin.maxY - aRect.maxY) + 8
            scrollView.setContentOffset(
                CGPoint(x: 0, y: computedY),
                animated: true
            )
        }
    }

    deinit {
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardDidShowNotification, object: nil)
        NotificationCenter.default.removeObserver(self, name: UIResponder.keyboardWillHideNotification, object: nil)
    }

    private func setupView() {
        view.backgroundColor = .systemBackground
        navigationItem.largeTitleDisplayMode = .never

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWasShown(_:)),
            name: UIResponder.keyboardDidShowNotification,
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(keyboardWillHide(_:)),
            name: UIResponder.keyboardWillHideNotification,
            object: nil
        )

        scrollView.addSubview(stack)
        view.addSubview(scrollView)

        let buttonItem = UIBarButtonItem(
            customView: {
                let button = UIButton(type: .system)
                button.setImage(UIImage(systemName: "checkmark"), for: .normal)
                button.addTarget(
                    self,
                    action: #selector(saveButtonTapped),
                    for: .touchUpInside
                )
                return button
            }()
        )
        navigationItem.rightBarButtonItem = buttonItem

        NSLayoutConstraint.activate([
            // Scroll View
            scrollView.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor
            ),
            scrollView.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor
            ),
            scrollView.topAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.topAnchor
            ),
            scrollView.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor
            ),

            // Stack View
            stack.leadingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.leadingAnchor,
                constant: 20
            ),
            stack.trailingAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.trailingAnchor,
                constant: -20
            ),
            stack.topAnchor.constraint(
                equalTo: scrollView.topAnchor,
                constant: 20
            ),
            stack.bottomAnchor.constraint(
                equalTo: scrollView.bottomAnchor,
                constant: -20
            ),
        ])
    }

    @objc func saveButtonTapped() {
        if let name = nameField.text, let category = categoryField.text {
            tableExpense.name = name
            tableExpense.category = category
            navigationController?.popViewController(animated: true)
            completionHandler(tableExpense)
        }
    }

}

extension ExpenseCreateViewController: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        let nextTag = textField.tag + 1

        if let nextResponder = textField.superview?.viewWithTag(nextTag) {
            nextResponder.becomeFirstResponder()
        } else {
            textField.resignFirstResponder()
        }
        return true
    }
}

#Preview {
    UIViewControllerRepresenting {
        UINavigationController(
            rootViewController: ExpenseCreateViewController { _ in }
        )
    }
}
