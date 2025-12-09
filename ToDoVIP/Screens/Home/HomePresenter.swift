//
//  HomePresenter.swift
//  ToDoVIP
//
//  Created by Enzo Henrique Botelho Romão on 09/12/25.
//

import Foundation

protocol HomePresentationLogic: AnyObject {
    func presentItems(response: Home.LoadItems.Response)
    func presentToggledTask(response: Home.ToggleTask.Response)
    func presentDeletedTask(response: Home.DeleteTask.Response)
    func presentNewTask(response: Home.AddTask.Response)
}

class HomePresenter: HomePresentationLogic {
    weak var viewController: HomeDisplayLogic?

    private func mapToDisplayedItems(items: [TodoItem]) -> [Home.LoadItems.ViewModel.DisplayedItem] {
        return items.map { item in
            return Home.LoadItems.ViewModel.DisplayedItem(
                id: item.id,
                title: item.title,
                isCompleted: item.isCompleted,
                checkmarkImageName: item.isCompleted ? "checkmark.circle.fill" : "circle"
            )
        }
    }

    func presentItems(response: Home.LoadItems.Response) {
        let displayedItems = mapToDisplayedItems(items: response.items)
        let viewModel = Home.LoadItems.ViewModel(displayedItems: displayedItems)
        viewController?.displayItems(viewModel: viewModel)
    }
    
    func presentToggledTask(response: Home.ToggleTask.Response) {
        let displayedItems = mapToDisplayedItems(items: response.items)
        let viewModel = Home.ToggleTask.ViewModel(displayedItems: displayedItems)
        viewController?.displayToggledTask(viewModel: viewModel)
    }
    
    func presentDeletedTask(response: Home.DeleteTask.Response) {
        let displayedItems = mapToDisplayedItems(items: response.items)
        let viewModel = Home.DeleteTask.ViewModel(displayedItems: displayedItems)
        viewController?.displayDeletedTask(viewModel: viewModel)
    }
    
    func presentNewTask(response: Home.AddTask.Response) {
        let displayedItems = mapToDisplayedItems(items: response.items)
        let viewModel = Home.AddTask.ViewModel(displayedItems: displayedItems)
        viewController?.displayNewTask(viewModel: viewModel)
    }
}
