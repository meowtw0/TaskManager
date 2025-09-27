//
//  TasksDescription.swift
//  Task Manager
//
//  Created by Evan on 23.09.2025.
//

import Foundation

protocol TaskProtocol {
    var title: String { get }
    var summary: String { get set }
}

class BusinessTask: TaskProtocol {
    init(title: String, summary: String, description: String? = nil, priority: Priority, status: Status, estimate: Int) {
        self.title = title
        self.summary = summary
        self.description = description
        self.priority = priority
        self.status = status
        self.estimate = estimate
    }
    
    let title: String
    var summary: String
    var description: String?
    var priority: Priority
    var status: Status
    var estimate: Int
}

class PersonalTask: TaskProtocol {
    init(title: String, summary: String, description: String? = nil, priority: Priority, status: Status) {
        self.title = title
        self.summary = summary
        self.description = description
        self.priority = priority
        self.status = status
    }
    
    let title: String
    var summary: String
    var description: String?
    var priority: Priority
    var status: Status
}

class ListTask: TaskProtocol {
    init(title: String, summary: String, items: [String]) {
        self.title = title
        self.summary = summary
        self.items = items
    }
    
    let title: String
    var summary: String
    var items: [String]
}

enum Priority: Int {
    case low = 0
    case medium = 1
    case high = 2
}

enum Status: String {
    case toDo = "To Do"
    case inProgress = "In Progress"
    case done = "Done"
}

enum TaskItem {
    case business(BusinessTask)
    case personal(PersonalTask)
    case list(ListTask)
}

enum TaskError: Error {
    case duplicateTitle
    case notFound
    case typeMismatch
}
