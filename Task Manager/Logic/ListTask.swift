//
//  ListTask.swift
//  Task Manager
//
//  Created by Evan on 06.10.2025.
//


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