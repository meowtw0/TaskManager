//
//  BusinessTask.swift
//  Task Manager
//
//  Created by Evan on 06.10.2025.
//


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