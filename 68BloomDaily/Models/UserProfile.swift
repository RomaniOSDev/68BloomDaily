//
//  UserProfile.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation

struct UserProfile: Codable {
    var name: String
    var avatarImageName: String?
    var unlockedGirlIds: [Int]
    var totalArticlesRead: Int
    var currentStreak: Int
    var bestStreak: Int
    var notificationsEnabled: Bool
    
    init(name: String = "Beautiful", 
         avatarImageName: String? = nil,
         unlockedGirlIds: [Int] = [],
         totalArticlesRead: Int = 0,
         currentStreak: Int = 0,
         bestStreak: Int = 0,
         notificationsEnabled: Bool = true) {
        self.name = name
        self.avatarImageName = avatarImageName
        self.unlockedGirlIds = unlockedGirlIds
        self.totalArticlesRead = totalArticlesRead
        self.currentStreak = currentStreak
        self.bestStreak = bestStreak
        self.notificationsEnabled = notificationsEnabled
    }
}
