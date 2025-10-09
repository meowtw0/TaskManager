//
//  Task_ManagerTests.swift
//  Task ManagerTests
//
//  Created by Evan on 29.09.2025.
//

import XCTest
@testable import Task_Manager

final class TaskManagerTests: XCTestCase {

    func test_addBusinessTask() throws {
        let taskManager = TaskManager()
        let businessTask = try taskManager.addBusinessTask(
            title: "Task_Business",
            summary: "Add_Jira_Task",
            priority: .high,
            status: .inProgress,
            estimate: 5
        )

        XCTAssertEqual(businessTask.title, "Task_Business")
        XCTAssertEqual(businessTask.summary, "Add_Jira_Task")
        XCTAssertEqual(businessTask.priority, .high)
        XCTAssertEqual(businessTask.status, .inProgress)
        XCTAssertEqual(businessTask.estimate, 5)
    }

    func test_addPersonalTask() throws {
        let taskManager = TaskManager()
        let personalTask = try taskManager.addPersonalTask(
            title: "Task_Personal1",
            summary: "Add_Jira_Task",
            priority: .high,
            status: .inProgress
        )

        XCTAssertEqual(personalTask.title, "Task_Personal1")
        XCTAssertEqual(personalTask.summary, "Add_Jira_Task")
        XCTAssertEqual(personalTask.priority, .high)
        XCTAssertEqual(personalTask.status, .inProgress)
    }

    func test_addListTask() throws {
        let taskManager = TaskManager()
        let listTask = try taskManager.addListTask(
            title: "Task_List",
            summary: "Add_Jira_Task",
            items: ["Task1", "Task2"]
        )

        XCTAssertEqual(listTask.title, "Task_List")
        XCTAssertEqual(listTask.summary, "Add_Jira_Task")
        XCTAssertEqual(listTask.items, ["Task1", "Task2"])
    }

    func test_updatePersonalTask() throws {
        let taskManager = TaskManager()
        _ = try taskManager.addPersonalTask(
            title: "Task_Personal_New",
            summary: "Add_Jira_Task_Old",
            priority: .low,
            status: .toDo
        )

        let updated = try taskManager.updatePersonalTask(
            title: "Task_Personal_New",
            summary: "Add_Jira_Task_New",
            description: "New details",
            priority: .high,
            status: .inProgress
        )
        XCTAssertEqual(updated.title, "Task_Personal_New")
        XCTAssertEqual(updated.summary, "Add_Jira_Task_New")
        XCTAssertEqual(updated.description, "New details")
        XCTAssertEqual(updated.priority, .high)
        XCTAssertEqual(updated.status, .inProgress)
    }

    func test_updateBusiness() throws {
        let taskManager = TaskManager()
        _ = try taskManager.addBusinessTask(
            title: "Task_Business_New",
            summary: "Add_Jira_Task_Old",
            priority: .low,
            status: .toDo,
            estimate: 5
        )

        let updated = try taskManager.updateBusinessTask(
            title: "Task_Business_New",
            summary: "Add_Jira_Task_New",
            description: "New details",
            priority: .high,
            status: .inProgress,
            estimate: 6
        )
        XCTAssertEqual(updated.title, "Task_Business_New")
        XCTAssertEqual(updated.summary, "Add_Jira_Task_New")
        XCTAssertEqual(updated.description, "New details")
        XCTAssertEqual(updated.priority, .high)
        XCTAssertEqual(updated.status, .inProgress)
        XCTAssertEqual(updated.estimate, 6)
    }

    func test_updateListTask() throws {
        let taskManager = TaskManager()
        _ = try taskManager.addListTask(
            title: "Task_List",
            summary: "Add_Jira_Task_Old",
            items: ["Task1", "Task2"]
        )

        let updated = try taskManager.updateListTask(
            title: "Task_List",
            summary: "Add_Jira_Task_New",
            items: ["Task2", "Task3"]
        )
        XCTAssertEqual(updated.title, "Task_List")
        XCTAssertEqual(updated.summary, "Add_Jira_Task_New")
        XCTAssertEqual(updated.items, ["Task2", "Task3"])

        // Пеевірка чи оновилася ліст таска ?
        let updatedList = try taskManager.getListTask(title: "Task_List")
        XCTAssertEqual(updatedList.items, ["Task2", "Task3"])
    }

    func test_deletePersonalTask() throws {
        let taskManager = TaskManager()
        _ = try taskManager.addPersonalTask(
            title: "Task_Personal_New",
            summary: "Add_Jira_Task_Old",
            priority: .low,
            status: .toDo
        )

        _ = try taskManager.deletePersonalTask(title: "Task_Personal_New")
        XCTAssertThrowsError(try taskManager.getPersonalTask(title: "Task_Personal_New")) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_deleteBusinessTask() throws {
        let taskManager = TaskManager()
        _ = try taskManager.addBusinessTask(
            title: "Task_Business_New",
            summary: "Add_Jira_Task_Old",
            priority: .low,
            status: .toDo,
            estimate: 5
        )

        _ = try taskManager.deleteBusinessTask(title: "Task_Business_New")
        XCTAssertThrowsError(try taskManager.getBusinessTask(title: "Task_Business_New")) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_deleteListTask() throws {
        let taskManager = TaskManager()
        _ = try taskManager.addListTask(
            title: "Task_List",
            summary: "Add_Jira_Task_Old",
            items: ["Task1", "Task2"]
        )

        _ = try taskManager.deleteListTask(title: "Task_List")
        XCTAssertThrowsError(try taskManager.getListTask(title: "Task_List")) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_getPersonalTask() throws {
        let taskManager = TaskManager()
        _ = try taskManager.addPersonalTask(
            title: "Task_Personal_New",
            summary: "Add_Jira_Task_Old",
            priority: .low,
            status: .toDo
        )

        let getPersonalTask = try taskManager.getPersonalTask(title: "Task_Personal_New")
        XCTAssertEqual(getPersonalTask.title, "Task_Personal_New")
        XCTAssertEqual(getPersonalTask.summary, "Add_Jira_Task_Old")
        XCTAssertEqual(getPersonalTask.priority, .low)
        XCTAssertEqual(getPersonalTask.status, .toDo)
    }

    func test_getBusinessTask() throws {
        let taskManager = TaskManager()
        _ = try taskManager.addBusinessTask(
            title: "Task_Business_New",
            summary: "Add_Jira_Task_Old",
            priority: .low,
            status: .toDo,
            estimate: 5
        )

        let getPBusinessTask = try taskManager.getBusinessTask(title: "Task_Business_New")
        XCTAssertEqual(getPBusinessTask.title, "Task_Business_New")
        XCTAssertEqual(getPBusinessTask.summary, "Add_Jira_Task_Old")
        XCTAssertEqual(getPBusinessTask.priority, .low)
        XCTAssertEqual(getPBusinessTask.status, .toDo)
        XCTAssertEqual(getPBusinessTask.estimate, 5)
    }

    func test_getListTask() throws {
        let taskManager = TaskManager()
        _ = try taskManager.addListTask(
            title: "Task_List",
            summary: "Add_Jira_Task_New",
            items: ["Task2", "Task3"]
        )

        let getListTask = try taskManager.getListTask(title: "Task_List")
        XCTAssertEqual(getListTask.title, "Task_List")
        XCTAssertEqual(getListTask.summary, "Add_Jira_Task_New")
        XCTAssertEqual(getListTask.items, ["Task2", "Task3"])
    }

    func test_getListTask_notFound() {
        let taskManager = TaskManager()
        XCTAssertThrowsError(try taskManager.getListTask(title: "Im not exists")) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_getPersonalTask_notFound() {
        let taskManager = TaskManager()
        XCTAssertThrowsError(try taskManager.getPersonalTask(title: "Im not exists")) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_getBusinessTask_notFound() {
        let taskManager = TaskManager()
        XCTAssertThrowsError(try taskManager.getBusinessTask(title: "Im not exists")) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_updatePersonalTask_notExists() {
        let taskManager = TaskManager()

        XCTAssertThrowsError(
            try taskManager.updatePersonalTask(
                title: "Im not exists",
                summary: "Im not exists",
                description: nil,
                priority: .high,
                status: .toDo
            )
        ) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_updateBusinessTask_notExists() {
        let taskManager = TaskManager()

        XCTAssertThrowsError(
            try taskManager.updateBusinessTask(
                title: "Im not exists",
                summary: "Im not exists",
                description: "Im not exists",
                priority: .medium,
                status: .toDo,
                estimate: 5
            )
        ) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_updateListTask_notExists() {
        let taskManager = TaskManager()

        XCTAssertThrowsError(
            try taskManager.updateListTask(
                title: "Im not exists",
                summary: "Im not exists",
                items: ["Im not exists"]
            )
        ) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_deletePersonalTask_notExists() {
        let taskManager = TaskManager()

        XCTAssertThrowsError(try taskManager.deletePersonalTask(title: "Im not exists")) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_DeleteBusinessTask_NotExists() {
        let taskManager = TaskManager()

        XCTAssertThrowsError(try taskManager.deleteBusinessTask(title: "Im not exists")) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_DeleteListTask_NotExists() {
        let taskManager = TaskManager()

        XCTAssertThrowsError(try taskManager.deleteListTask(title: "Im not exists")) { error in
            XCTAssertEqual(error as? TaskError, .notFound)
        }
    }

    func test_addPersonalTask_Duplicate() throws {
        let taskManager = TaskManager()

        _ = try taskManager.addPersonalTask(
            title: "Duplicate",
            summary: "Duplicate",
            description: nil,
            priority: .low,
            status: .done
        )

        XCTAssertThrowsError(
            try taskManager.addPersonalTask(
                title: "Duplicate",
                summary: "Duplicate",
                description: "Duplicate",
                priority: .low,
                status: .done
            )
        ) { error in
            XCTAssertEqual(error as? TaskError, .duplicateTitle)
        }
    }

    func test_addBusinessTask_Duplicate() throws {
        let taskManager = TaskManager()

        _ = try taskManager.addBusinessTask(
            title: "Duplicate",
            summary: "Duplicate",
            description: "Duplicate",
            priority: .low,
            status: .done,
            estimate: 5
        )

        XCTAssertThrowsError(
            try taskManager.addBusinessTask(
                title: "Duplicate",
                summary: "Duplicate",
                description: "Duplicate",
                priority: .low,
                status: .done,
                estimate: 5
            )
        ) { error in
            XCTAssertEqual(error as? TaskError, .duplicateTitle)
        }
    }

    func test_addListTask_Duplicate() throws {
        let taskManager = TaskManager()

        _ = try taskManager.addListTask(
            title: "Duplicate",
            summary: "Duplicate",
            items: ["Item"]
        )

        XCTAssertThrowsError(
            try taskManager.addListTask(
                title: "Duplicate",
                summary: "Duplicate",
                items: ["Item"]
            )
        ) { error in
            XCTAssertEqual(error as? TaskError, .duplicateTitle)
        }
    }

    func test_addPersonalTask_Empty() {
        let taskManager = TaskManager()

        XCTAssertThrowsError(
            try taskManager.addPersonalTask(
                title: "",
                summary: "",
                description: "",
                priority: .high,
                status: .done
            )
        ) { error in
            XCTAssertEqual(error as? TaskError, .emptyValue)
        }
    }

    func test_addBusinessTask_Empty() {
        let taskManager = TaskManager()

        XCTAssertThrowsError(
            try taskManager.addBusinessTask(
                title: "",
                summary: "",
                description: "",
                priority: .high,
                status: .done,
                estimate: 5
            )
        ) { error in
            XCTAssertEqual(error as? TaskError, .emptyValue)
        }
    }

    func test_addListTask_Empty() {
        let taskManager = TaskManager()

        XCTAssertThrowsError(
            try taskManager.addListTask(
                title: "",
                summary: "",
                items: [""]
            )
        ) { error in
            XCTAssertEqual(error as? TaskError, .emptyValue)
        }
    }
    
    func test_sortPersonalTask() throws {
        let taskManager = TaskManager()
        
        _ = try taskManager.addPersonalTask(
            title: "Task_Personal1",
            summary: "Add_Jira_Task",
            priority: .high,
            status: .inProgress
        )
        
        _ = try taskManager.addPersonalTask(
            title: "Task_Personal2",
            summary: "Add_Jira_Task",
            priority: .high,
            status: .inProgress
        )
        
        _ = try taskManager.addPersonalTask(
            title: "Task_Personal3",
            summary: "Add_Jira_Task",
            priority: .low,
            status: .inProgress
        )
        
        _ = try taskManager.addPersonalTask(
            title: "Task_Personal4",
            summary: "Add_Jira_Task",
            priority: .medium,
            status: .inProgress
        )
        
        let sortPersonalTasks = taskManager.personalTaskSort.map{$0.priority}
        XCTAssertEqual(sortPersonalTasks, [.high, .high, .medium, .low])
    }
    
    func test_sortBusinessTasks() throws {
        let taskManager = TaskManager()

        _ = try taskManager.addBusinessTask(
            title: "Task_Business",
            summary: "Add_Jira_Task",
            priority: .high,
            status: .inProgress,
            estimate: 5
        )
        
        _ = try taskManager.addBusinessTask(
            title: "Task_Business1",
            summary: "Add_Jira_Task",
            priority: .low,
            status: .inProgress,
            estimate: 5
        )
        
        _ = try taskManager.addBusinessTask(
            title: "Task_Business2",
            summary: "Add_Jira_Task",
            priority: .high,
            status: .inProgress,
            estimate: 5
        )
        
        _ = try taskManager.addBusinessTask(
            title: "Task_Business3",
            summary: "Add_Jira_Task",
            priority: .medium,
            status: .inProgress,
            estimate: 5
        )
        
        let sortBusinessTasks = taskManager.businessTaskSort.map {$0.priority}
        XCTAssertEqual(sortBusinessTasks, [.high, .high, .medium, .low])
    }
    
    func sortListTasks() throws {
        let taskManager = TaskManager()
        
        _ = try taskManager.addListTask(title: "Task1", summary: "Task1", items: ["Sport", "Work"])
        _ = try taskManager.addListTask(title: "Task2", summary: "Task2", items: ["Sport", "Work"])
        _ = try taskManager.addListTask(title: "Task3", summary: "Task3", items: ["Sport", "Work"])
        
        let sortListTasks = taskManager.listTaskSort.map{$0.title}
        XCTAssertEqual(sortListTasks, ["Task1", "Task2", "Task3"])
        
    }
    
}
