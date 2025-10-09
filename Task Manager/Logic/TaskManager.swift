//
//  TaskManager.swift
//  Task Manager
//
//  Created by Evan on 23.09.2025.
//

import Foundation

class TaskManager {
    
    enum TaskItem {
        case business(BusinessTask)
        case personal(PersonalTask)
        case list(ListTask)
    }
    
    var storage: [String: TaskItem] = [:]
    
    func addBusinessTask(
        title: String,
        summary: String,
        description: String? = nil,
        priority: Priority,
        status: Status,
        estimate: Int
    ) throws -> BusinessTask {
        guard !title.isEmpty, !summary.isEmpty else {
            throw TaskError.emptyValue
        }
        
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
        guard !title.isEmpty, !summary.isEmpty else {
            throw TaskError.emptyValue
        }
        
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
        guard !title.isEmpty, !summary.isEmpty else {
            throw TaskError.emptyValue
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
        
        guard !title.isEmpty, !summary.isEmpty else {
            throw TaskError.emptyValue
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
        
        guard !title.isEmpty, !summary.isEmpty else {
            throw TaskError.emptyValue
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
        
        guard !title.isEmpty, !summary.isEmpty else {
            throw TaskError.emptyValue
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
            throw TaskError.wrongType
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
            throw TaskError.wrongType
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
            throw TaskError.wrongType
        }
        
        return task
    }
    
    func deleteBusinessTask(title: String) throws -> BusinessTask {
        guard let existing = storage[title] else {
            throw TaskError.notFound
        }
        
        guard case let .business(task) = existing else {
            throw TaskError.wrongType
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
            throw TaskError.wrongType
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
            throw TaskError.wrongType
        }
        
        storage.removeValue(forKey: title)
        
        return task
    }
    
    var listTask: [ListTask] {
        let allListTasks = storage.values
        var filteredListTasks: [ListTask] = []
        
        for value in allListTasks {
            switch value {
            case .list(let listTask):
                filteredListTasks.append(listTask)
            case .personal, .business: continue
            }
        }
        return filteredListTasks
    }
    
    var personalTaskSort: [PersonalTask] {
        storage.values
            .compactMap { value in
                if case let .personal(task) = value {
                    return task
                } else {
                    return nil
                }
            }
            .sorted { $0.priority.rawValue > $1.priority.rawValue }
    }
    
    var businessTaskSort: [BusinessTask] {
        storage.values
            .compactMap { value in
                if case let .business(task) = value {
                    return task
                } else {
                    return nil
                }
            }
            .sorted { $0.priority.rawValue > $1.priority.rawValue }
    }
    
    var listTaskSort: [ListTask] {
        storage.values
            .compactMap { value in
                if case let .list(task) = value {
                    return task
                } else {
                    return nil
                }
                
            }
            .sorted { $0.title < $1.title }
        
    }
    
    var businessAndPersonalTasksSorted: [TaskItem] {
        let unitedTasks = storage.values.reduce(into: [TaskItem]()) { result, value in
            switch value {
            case .business, .personal:
                result.append(value)
            case .list:
                break
            }
        }
        
        let sortedPriority = unitedTasks.sorted { first, second in
            func priority(of item: TaskItem) -> Int {
                switch item {
                case .business(let task): return task.priority.rawValue
                case .personal(let task): return task.priority.rawValue
                case .list: return -1
                }
            }
            return priority(of: first) > priority(of: second)
        }
        
        return sortedPriority
    }
    
    }
    



        
