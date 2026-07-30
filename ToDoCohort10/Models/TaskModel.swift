//
//  TaskModel.swift
//  ToDoCohort10
//
//  Created by Robert Vinson on 7/30/26.
//

import Foundation

struct Task: Identifiable {
    let id = UUID()
    var title: String
    var estimatedMinutes: Int = 30
    var dayOfWeek: String = "Monday"
    var priority: String = "P"
    var isDone: Bool = false
}
