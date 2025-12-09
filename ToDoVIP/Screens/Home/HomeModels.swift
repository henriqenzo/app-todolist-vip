//
//  HomeModels.swift
//  ToDoVIP
//
//  Created by Enzo Henrique Botelho Romão on 09/12/25.
//

import Foundation

enum Home {
    enum LoadItems {
        struct Request {}
        struct Response {
            let items: [TodoItem]
        }
        struct ViewModel {
            struct DisplayedItem {
                let id: UUID
                let title: String
                let isCompleted: Bool
                let checkmarkImageName: String
            }
            let displayedItems: [DisplayedItem]
        }
    }
    
    enum ToggleTask {
        struct Request {
            let index: Int
        }
        struct Response {
            let items: [TodoItem]
        }
        struct ViewModel {
            let displayedItems: [Home.LoadItems.ViewModel.DisplayedItem]
        }
    }
    
    enum DeleteTask {
        struct Request {
            let index: Int
        }
        struct Response {
            let items: [TodoItem]
        }
        struct ViewModel {
            let displayedItems: [Home.LoadItems.ViewModel.DisplayedItem]
        }
    }
    
    enum AddTask {
        struct Request {
            let title: String
        }
        struct Response {
            let items: [TodoItem]
        }
        struct ViewModel {
            let displayedItems: [Home.LoadItems.ViewModel.DisplayedItem]
        }
    }
}
