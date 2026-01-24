//
//  Habit.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation

struct Habit: Identifiable, Codable {
    let id: UUID
    let title: String
    let emoji: String
    let description: String
    var isCustom: Bool // true for user-created habits
    
    init(id: UUID = UUID(), title: String, emoji: String, description: String, isCustom: Bool = false) {
        self.id = id
        self.title = title
        self.emoji = emoji
        self.description = description
        self.isCustom = isCustom
    }
}

struct HabitCompletion: Identifiable, Codable {
    let id: UUID
    let habitId: UUID
    let date: Date
    var isCompleted: Bool
    
    init(id: UUID = UUID(), habitId: UUID, date: Date, isCompleted: Bool = false) {
        self.id = id
        self.habitId = habitId
        self.date = date
        self.isCompleted = isCompleted
    }
}
