//
//  AchievementsViewModel.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation
import Combine

class AchievementsViewModel: ObservableObject {
    @Published var achievements: [Achievement] = []
    @Published var newlyUnlocked: [Achievement] = []
    
    private var notificationObserver: NSObjectProtocol?
    
    init() {
        loadAchievements()
        setupNotifications()
    }
    
    private func setupNotifications() {
        notificationObserver = NotificationCenter.default.addObserver(
            forName: NSNotification.Name("CheckAchievements"),
            object: nil,
            queue: .main
        ) { [weak self] _ in
            self?.checkAndUnlockAchievements()
        }
    }
    
    deinit {
        if let observer = notificationObserver {
            NotificationCenter.default.removeObserver(observer)
        }
    }
    
    func loadAchievements() {
        achievements = DataManager.shared.getAllAchievements()
        checkAndUnlockAchievements()
    }
    
    func checkAndUnlockAchievements() {
        let profile = DataManager.shared.getUserProfile()
        let completions = DataManager.shared.getHabitCompletions()
        let calendar = Calendar.current
        
        // Calculate total completions
        let totalCompletions = completions.filter { $0.isCompleted }.count
        
        // Calculate current streak
        var streak = 0
        var currentDate = calendar.startOfDay(for: Date())
        while true {
            let dayCompletions = completions.filter { completion in
                completion.isCompleted &&
                calendar.isDate(completion.date, inSameDayAs: currentDate)
            }
            if dayCompletions.isEmpty {
                break
            }
            streak += 1
            guard let previousDate = calendar.date(byAdding: .day, value: -1, to: currentDate) else {
                break
            }
            currentDate = previousDate
        }
        
        var hasNewUnlocks = false
        
        for index in achievements.indices {
            if achievements[index].isUnlocked {
                continue
            }
            
            var shouldUnlock = false
            var currentValue = 0
            
            switch achievements[index].type {
            case .streak:
                currentValue = streak
                shouldUnlock = streak >= achievements[index].requirement
                
            case .rituals:
                currentValue = totalCompletions
                shouldUnlock = totalCompletions >= achievements[index].requirement
                
            case .articles:
                currentValue = profile.totalArticlesRead
                shouldUnlock = profile.totalArticlesRead >= achievements[index].requirement
                
            case .photos:
                currentValue = profile.unlockedGirlIds.count
                shouldUnlock = profile.unlockedGirlIds.count >= achievements[index].requirement
                
            case .milestones:
                switch achievements[index].id {
                case "first_ritual":
                    shouldUnlock = totalCompletions >= 1
                case "week_complete":
                    shouldUnlock = streak >= 7
                case "month_complete":
                    shouldUnlock = streak >= 30
                case "all_photos":
                    shouldUnlock = profile.unlockedGirlIds.count >= 10
                default:
                    break
                }
            }
            
            if shouldUnlock {
                achievements[index].isUnlocked = true
                achievements[index].unlockedDate = Date()
                newlyUnlocked.append(achievements[index])
                hasNewUnlocks = true
            }
        }
        
        if hasNewUnlocks {
            DataManager.shared.saveAchievements(achievements)
        }
    }
    
    var unlockedCount: Int {
        achievements.filter { $0.isUnlocked }.count
    }
    
    var totalCount: Int {
        achievements.count
    }
    
    var achievementsByType: [AchievementType: [Achievement]] {
        Dictionary(grouping: achievements, by: { $0.type })
    }
    
    var progress: Double {
        guard totalCount > 0 else { return 0 }
        return Double(unlockedCount) / Double(totalCount)
    }
}
