//
//  ViewController.swift
//  DakotaGoodmanAssign5
//
//  Created by Goodman, Dakota K. on 4/16/26.
//

import UIKit

class ListViewController: UIViewController {

    var toDoList = [String]()

    @IBOutlet weak var toDoTableView: UITableView!
    
    override func prepare(for segue: UIStoryboardSegue, sender: Any?) {
        if let vc = segue.destination.children.first as? AddViewController{
            vc.listVC = self
            vc.delegate = self
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        let center = NotificationCenter.default
        center.addObserver(forName: .toDoDidInsert, object: nil, queue: .main) { noti in
            if let todo = noti.userInfo?[Key.todo] as? String{
                self.toDoList.append(todo)
                self.toDoTableView.reloadData()
            }
        }
    }


}

enum Key{
    case todo
}


extension ListViewController: ToDoDelegate{
    func addViewController(_ vc: UIViewController, didInsert todo: String) {
        toDoList.append("\(todo) (Delegate)")
        toDoTableView.reloadData()
    }
    
    func addViewControllerDidCancel(_ vc: UIViewController) {
        
    }
    
    
}

extension ListViewController: UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return toDoList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        cell.textLabel?.text = toDoList[indexPath.row]
        return cell
    }
}


