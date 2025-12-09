//
//  ModalViewController.swift
//  ToDoVIP
//
//  Created by Enzo Henrique Botelho Romão on 09/12/25.
//

import UIKit

protocol ModalVCDelegate: AnyObject {
    func didAddNewTask(title: String)
}

class ModalViewController: UIViewController {
    
    weak var delegate: ModalVCDelegate?
    
    let modalView = ModalView()
    
    private var itemTitle: String = ""
    
    override func loadView() {
        view = modalView
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        title = "Modal"
        navigationController?.navigationBar.isHidden = true
        modalView.delegate = self
    }

}

extension ModalViewController: ModalViewDelegate {
    func titleDidChange(_ sender: UITextField) {
        let text = sender.text ?? ""
        itemTitle = text
    }
    
    func didTapAddButton() {
        guard !itemTitle.isEmpty else { return }
        delegate?.didAddNewTask(title: itemTitle)
        dismiss(animated: true, completion: nil)
    }
}
