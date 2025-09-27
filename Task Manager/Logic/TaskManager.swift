//
//  TaskManager.swift
//  Task Manager
//
//  Created by Evan on 23.09.2025.
//

import Foundation

class TaskManager {
    
    var storage: [String: TaskItem] = [:]
    
    func addBusinessTask(
        title: String,
        summary: String,
        description: String? = nil,
        priority: Priority,
        status: Status,
        estimate: Int
    ) throws -> BusinessTask {
        guard storage[title] == nil else {
            throw TaskError.duplicateTitle
        }
        let task = BusinessTask(
            title: title,
            summary: summary,
            description: description,
            priority: priority,
            status: status,
            estimate: estimate
        )
        storage[title] = .business(task)
        
        return task
    }
    
    func addPersonalTask (
        title: String,
        summary: String,
        description: String? = nil,
        priority: Priority,
        status: Status
    ) throws -> PersonalTask {
        guard storage[title] == nil else {
            throw TaskError.duplicateTitle
        }
        let task = PersonalTask (
            title: title,
            summary: summary,
            description: description,
            priority: priority,
            status: status
        )
        storage[title] = .personal(task)
        
        return task
    }
    
    func addListTask (
        title: String,
        summary: String,
        items: [String] = []
    ) throws -> ListTask {
        guard storage[title] == nil else {
            throw TaskError.duplicateTitle
        }
        let task = ListTask (
            title: title,
            summary: summary,
            items: items
        )
        storage[title] = .list(task)
        
        return task
    }
    
    func updateBusinessTask (
        title: String,
        summary: String,
        description: String? = nil,
        priority: Priority,
        status: Status,
        estimate: Int
    ) throws -> BusinessTask {
        guard let existing = storage[title] else {
            throw TaskError.notFound
        }

        guard case .business = existing else {
            throw TaskError.typeMismatch
        }

        let updatedBusinessTask = BusinessTask(
            title: title,
            summary: summary,
            description: description,
            priority: priority,
            status: status,
            estimate: estimate
        )
        storage[title] = .business(updatedBusinessTask)

        return updatedBusinessTask
    }
    
    func updatePersonalTask(
        title: String,
        summary: String,
        description: String? = nil,
        priority: Priority,
        status: Status
    ) throws -> PersonalTask {
        guard let existing = storage[title] else {
            throw TaskError.notFound
        }

        guard case .personal = existing else {
            throw TaskError.typeMismatch
        }

        let updatedPersonalTask = PersonalTask(
            title: title,
            summary: summary,
            description: description,
            priority: priority,
            status: status
        )
        storage[title] = .personal(updatedPersonalTask)

        return updatedPersonalTask
    }
    
    func updateListTask(
        title: String,
        summary: String,
        items: [String] = []
    ) throws -> ListTask {
        guard let existing = storage[title] else {
            throw TaskError.notFound
        }

        guard case .list = existing else {
            throw TaskError.typeMismatch
        }

        let updatedListTask = ListTask(
            title: title,
            summary: summary,
            items: items
        )

        storage[title] = .list(updatedListTask)

        return updatedListTask
    }
    
    func getBusinessTask(
        title: String
    ) throws -> BusinessTask {
        guard let existing = storage[title] else {
            throw TaskError.notFound
        }
        
        guard case let .business(task) = existing else {
            throw TaskError.typeMismatch
        }

        return task
    }
    
    func getPersonalTask(
        title: String
    ) throws -> PersonalTask {
        guard let existing = storage[title] else {
            throw TaskError.notFound
        }
        
        guard case let .personal(task) = existing else {
            throw TaskError.typeMismatch
        }

        return task
    }
    
    func getListTask(
        title: String
    ) throws -> ListTask {
        guard let existing = storage[title] else {
            throw TaskError.notFound
        }
        
        guard case let .list(task) = existing else {
            throw TaskError.typeMismatch
        }
        
        return task
    }
    
    func deleteBusinessTask(title: String) throws -> BusinessTask {
        guard let existing = storage[title] else {
            throw TaskError.notFound
        }
        
        guard case let .business(task) = existing else {
            throw TaskError.typeMismatch
        }
        
        storage.removeValue(forKey: title)
        
        return task
    }
    
    func deletePersonalTask(
        title: String
    ) throws -> PersonalTask {
        guard let existing = storage[title] else {
            throw TaskError.notFound
        }
        
        guard case let .personal(task) = existing else {
            throw TaskError.typeMismatch
        }
        
        storage.removeValue(forKey: title)
        
        return task
    }
    
    func deleteListTask(
        title: String
    ) throws -> ListTask {
        guard let existing = storage[title] else {
            throw TaskError.notFound
        }
        
        guard case let .list(task) = existing else {
            throw TaskError.typeMismatch
        }
        
        storage.removeValue(forKey: title)
        
        return task
    }
    
    
    }
    



        
