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

enum Priority: Int {
    case low = 0
    case medium = 1
    case high = 2
}

enum Status: Int {
    case toDo = 0
    case inProgress = 1
    case done = 2
}

enum TaskError: Error {
    case duplicateTitle
    case notFound
    case wrongType
    case emptyValue
}
