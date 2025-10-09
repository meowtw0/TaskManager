//
//  PersonalTask.swift
//  Task Manager
//
//  Created by Evan on 06.10.2025.
//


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