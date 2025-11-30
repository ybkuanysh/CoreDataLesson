//
//  ViewController.swift
//  CoreDataLesson
//
//  Created by Kuanysh Yabekov on 28.11.2025.
//

//import CoreData
import SwiftUI
import UIKit

struct TableExpense: Identifiable {
    let id: UUID = UUID()
    var name: String = ""
    var category: String = ""

    static func mock() -> [Self] {
        [
            .init(name: "Молоко", category: "Продукты"),
            .init(name: "Чай", category: "Продукты"),
            .init(name: "Стиральный порошок", category: "Химия"),
            .init(name: "Курс Pointfree", category: "Образование"),
            .init(name: "Бензин", category: "Машина"),
            .init(name: "Омывайка", category: "Машина"),
        ]
    }
}

class ExpensesTableController: UITableViewController {
    //    var persistentContainer: NSPersistentContainer = {
    //        let container = NSPersistentContainer(name: "ExpensesContainer")
    //        container.loadPersistentStores(completionHandler: {
    //            (storeDescription, error) in
    //            if let error = error as NSError? {
    //                fatalError("Unresolved error \(error), \(error.userInfo)")
    //            }
    //        })
    //        return container
    //    }()
    //
    //    lazy var context: NSManagedObjectContext = {
    //        return persistentContainer.viewContext
    //    }()
    var tableData = TableExpense.mock()

    let reuseIdentifier = "ExpensesCell"

    override func viewDidLoad() {
        super.viewDidLoad()
        setupView()
    }

    func setupView() {
        view.backgroundColor = .systemBackground
        navigationItem.title = "Расходы"

        let barButton = UIBarButtonItem(
            customView: {
                let button = UIButton(type: .system)
                button.tintColor = .label
                button.setImage(.init(systemName: "plus"), for: .normal)
                button.addTarget(
                    self,
                    action: #selector(addButtonTapped),
                    for: .touchUpInside
                )
                return button
            }()
        )
        navigationItem.rightBarButtonItem = barButton

        navigationController?.navigationBar.prefersLargeTitles = true
        tableView.register(
            UITableViewCell.self,
            forCellReuseIdentifier: reuseIdentifier
        )
        clearsSelectionOnViewWillAppear = true
    }

    @objc func addButtonTapped() {
        let createVC = ExpenseCreateViewController { [weak self] expense in
            guard let self else {
                fatalError("self is nil and can't save data")
            }
            tableData.append(expense)
            tableView.reloadData()
        }
        navigationController?.pushViewController(createVC, animated: true)
    }

    func routeToExpenseDetails(expense: TableExpense) {
        let detailsVC = ExpenseDetailsViewController(expense: expense)
        navigationController?.pushViewController(detailsVC, animated: true)
    }
}

extension ExpensesTableController {
    override func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        tableData.count
    }
    override func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(
            withIdentifier: reuseIdentifier,
            for: indexPath
        )
        var content = cell.defaultContentConfiguration()
        content.text = tableData[indexPath.row].name
        content.secondaryText = tableData[indexPath.row].category
        cell.contentConfiguration = content
        return cell
    }
}

extension ExpensesTableController {
    override func tableView(
        _ tableView: UITableView,
        trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        return UISwipeActionsConfiguration(actions: [
            .init(
                style: .destructive,
                title: "Удалить",
                handler: { [weak self] _, _, completionHandler in
                    guard let self else {
                        completionHandler(false)
                        return
                    }
                    self.tableData.remove(at: indexPath.row)
                    self.tableView.deleteRows(at: [indexPath], with: .left)
                    completionHandler(true)
                }
            )
        ])
    }

    override func tableView(
        _ tableView: UITableView,
        leadingSwipeActionsConfigurationForRowAt indexPath: IndexPath
    ) -> UISwipeActionsConfiguration? {
        return UISwipeActionsConfiguration(actions: [
            .init(
                style: .normal,
                title: "Menu",
                handler: { [weak self] _, view, completionHandler in
                    guard let self else {
                        completionHandler(false)
                        return
                    }
                    self.routeToExpenseDetails(
                        expense: self.tableData[indexPath.row]
                    )
                    completionHandler(true)
                }
            )
        ])
    }

    override func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        routeToExpenseDetails(expense: tableData[indexPath.row])
    }
}

#Preview {
    UIViewControllerRepresenting {
        UINavigationController(
            rootViewController: ExpensesTableController()
        )
    }
}
