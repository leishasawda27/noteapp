//
//  ListModel.swift
//  noteapp
//
//  Created by students on 17/12/25.
//

import Foundation
//
//  ListModel.swift
//  TODoAPP
//
//  Created by Yagnikk on 12/4/25.
//
import SwiftData

@Model
class Item {
    var title: String
    var isCompleted: Bool = false
    init(title: String, isCompleted: Bool) {
        self.title = title
        self.isCompleted = false
    }
}

