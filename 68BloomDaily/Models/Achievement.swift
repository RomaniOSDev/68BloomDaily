//
//  Achievement.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation

enum AchievementType: String, Codable, CaseIterable {
    case streak = "Streak"
    case rituals = "Rituals"
    case articles = "Articles"
    case photos = "Photos"
    case milestones = "Milestones"
}

struct Achievement: Identifiable, Codable {
    let id: String
    let title: String
    let description: String
    let emoji: String
    let type: AchievementType
    let requirement: Int // Target value to unlock
    var isUnlocked: Bool
    var unlockedDate: Date?
    
    init(id: String, title: String, description: String, emoji: String, type: AchievementType, requirement: Int, isUnlocked: Bool = false, unlockedDate: Date? = nil) {
        self.id = id
        self.title = title
        self.description = description
        self.emoji = emoji
        self.type = type
        self.requirement = requirement
        self.isUnlocked = isUnlocked
        self.unlockedDate = unlockedDate
    }
}
