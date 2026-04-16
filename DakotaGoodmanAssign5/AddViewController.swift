//
//  AddViewController.swift
//  DakotaGoodmanAssign5
//
//  Created by Goodman, Dakota K. on 4/16/26.
//

import UIKit

class AddViewController: UIViewController {
    
    var listVC: ListViewController?
    
    @IBOutlet weak var propertyTextField: UITextField!
    @IBOutlet weak var delegateTextField: UITextField!
    @IBOutlet weak var notificationTextField: UITextField!
    
    weak var delegate: ToDoDelegate?
    
    @IBAction func cancel(_ sender: Any) {
        dismiss(animated: true)
    }
    
    @IBAction func save(_ sender: Any) {
        //Property Return
        if let input1 = propertyTextField.text, !input1.isEmpty{
            listVC?.toDoList.append("\(input1) (Property)") //optional chainning
        }
        listVC?.toDoTableView.reloadData()
        
        //Delegate Return
        if let input2 = delegateTextField.text, !input2.isEmpty{
            delegate?.addViewController(self, didInsert: input2)
        }
        
        //Notification Center Return
        if let input3 = notificationTextField.text, !input3.isEmpty{
            let center = NotificationCenter.default
            center.post(name: .toDoDidInsert, object: nil, userInfo: [Key.todo: "\(input3) (Notification Center)"])
        }
        
        dismiss(animated: true)

    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
}

extension NSNotification.Name{
    static let toDoDidInsert = NSNotification.Name("toDoDidInsert")
}
