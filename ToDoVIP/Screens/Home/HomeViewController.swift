//
//  HomeViewController.swift
//  ToDoVIP
//
//  Created by Enzo Henrique Botelho Romão on 09/12/25.
//

import UIKit

protocol HomeDisplayLogic: AnyObject {
    func displayItems(viewModel: Home.LoadItems.ViewModel)
    func displayToggledTask(viewModel: Home.ToggleTask.ViewModel)
    func displayDeletedTask(viewModel: Home.DeleteTask.ViewModel)
    func displayNewTask(viewModel: Home.AddTask.ViewModel)
}

class HomeViewController: UIViewController {
    
    var interactor: HomeBusinessLogic?
    
    private let homeView = HomeView()
    private var displayedItems: [Home.LoadItems.ViewModel.DisplayedItem] = []
    
    override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
        setupVIP()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupVIP()
    }
    
    private func setupVIP() {
        let viewController = self
        let interactor = HomeInteractor()
        let presenter = HomePresenter()
        
        viewController.interactor = interactor
        interactor.presenter = presenter
        presenter.viewController = viewController
    }

    override func loadView() {
        view = homeView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Home"
        navigationController?.navigationBar.isHidden = true
        homeView.delegate = self
        
        let request = Home.LoadItems.Request()
        interactor?.loadInitialItems(request: request)
    }

}

extension HomeViewController: HomeDisplayLogic {
    
    private func updateUI(with displayedItems: [Home.LoadItems.ViewModel.DisplayedItem]) {
        self.displayedItems = displayedItems
        homeView.updateItems(displayedItems)
    }
    
    func displayItems(viewModel: Home.LoadItems.ViewModel) {
        updateUI(with: viewModel.displayedItems)
    }
    
    func displayToggledTask(viewModel: Home.ToggleTask.ViewModel) {
        updateUI(with: viewModel.displayedItems)
    }
    
    func displayDeletedTask(viewModel: Home.DeleteTask.ViewModel) {
        updateUI(with: viewModel.displayedItems)
    }
    
    func displayNewTask(viewModel: Home.AddTask.ViewModel) {
        updateUI(with: viewModel.displayedItems)
    }
}

extension HomeViewController: HomeViewDelegate {
    func didTapPlusButton() {
        let modalVC = ModalViewController()
        modalVC.delegate = self
        modalVC.modalPresentationStyle = .pageSheet
        let customDetentIdentifier = UISheetPresentationController.Detent.Identifier("customDetent")
        let customDetent = UISheetPresentationController.Detent.custom(identifier: customDetentIdentifier) { context in
            return 280
        }
        modalVC.sheetPresentationController?.detents = [customDetent]
        present(modalVC, animated: true, completion: nil)
    }
    
    func didToggleTask(at index: Int) {
        let request = Home.ToggleTask.Request(index: index)
        interactor?.toggleTaskCompletion(request: request)
    }
    
    func didDeleteTask(at index: Int) {
        let request = Home.DeleteTask.Request(index: index)
        interactor?.deleteTask(request: request)
    }
}

extension HomeViewController: ModalVCDelegate {
    func didAddNewTask(title: String) {
        let request = Home.AddTask.Request(title: title)
        interactor?.addNewTask(request: request)
    }
}
