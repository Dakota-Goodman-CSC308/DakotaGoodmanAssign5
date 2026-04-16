//
//  ToDoDelegate.swift
//  DakotaGoodmanAssign5
//
//  Created by Goodman, Dakota K. on 4/16/26.
//

import UIKit

protocol ToDoDelegate: AnyObject{
    //insert
    func addViewController(_ vc: UIViewController, didInsert todo: String)
    //cancel
    func addViewControllerDidCancel(_ vc: UIViewController)
}

