//
//  HomeInteractor.swift
//  ToDoVIP
//
//  Created by Enzo Henrique Botelho Romão on 09/12/25.
//

import Foundation

protocol HomeBusinessLogic: AnyObject {
    func loadInitialItems(request: Home.LoadItems.Request)
    func toggleTaskCompletion(request: Home.ToggleTask.Request)
    func deleteTask(request: Home.DeleteTask.Request)
    func addNewTask(request: Home.AddTask.Request)
}

class HomeInteractor: HomeBusinessLogic {
    var presenter: HomePresentationLogic?
    var items: [TodoItem] = []

    func loadInitialItems(request: Home.LoadItems.Request) {
        let response = Home.LoadItems.Response(items: items)
        presenter?.presentItems(response: response)
    }

    func toggleTaskCompletion(request: Home.ToggleTask.Request) {
        items[request.index].toggleCompletion()

        let response = Home.ToggleTask.Response(items: items)
        presenter?.presentToggledTask(response: response)
    }

    func deleteTask(request: Home.DeleteTask.Request) {
        items.remove(at: request.index)
        
        let response = Home.DeleteTask.Response(items: items)
        presenter?.presentDeletedTask(response: response)
    }
    
    func addNewTask(request: Home.AddTask.Request) {
        let newItem = TodoItem(title: request.title)
        items.append(newItem)
        
        let response = Home.AddTask.Response(items: items)
        presenter?.presentNewTask(response: response)
    }
}
