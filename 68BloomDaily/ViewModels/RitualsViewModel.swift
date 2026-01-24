//
//  RitualsViewModel.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation
import Combine

class RitualsViewModel: ObservableObject {
    @Published var habits: [Habit] = []
    @Published var completions: [HabitCompletion] = []
    @Published var currentStreak: Int = 0
    
    init() {
        loadHabits()
        loadCompletions()
        calculateStreak()
    }
    
    func loadHabits() {
        habits = DataManager.shared.getAllHabits()
    }
    
    func addCustomHabit(_ habit: Habit) {
        let customHabit = Habit(id: habit.id, title: habit.title, emoji: habit.emoji, description: habit.description, isCustom: true)
        DataManager.shared.saveCustomHabit(customHabit)
        loadHabits()
    }
    
    func deleteHabit(_ habit: Habit) {
        if habit.isCustom {
            DataManager.shared.deleteCustomHabit(habit.id)
            loadHabits()
        }
    }
    
    func loadCompletions() {
        completions = DataManager.shared.getHabitCompletions()
    }
    
    func toggleHabit(_ habit: Habit, for date: Date = Date()) {
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: date)
        
        if let index = completions.firstIndex(where: { 
            $0.habitId == habit.id && 
            calendar.isDate($0.date, inSameDayAs: startOfDay)
        }) {
            completions[index].isCompleted.toggle()
        } else {
            let completion = HabitCompletion(habitId: habit.id, date: startOfDay, isCompleted: true)
            completions.append(completion)
        }
        
        DataManager.shared.saveHabitCompletions(completions)
        calculateStreak()
        checkForRewards()
        checkAchievements()
    }
    
    private func checkAchievements() {
        // Trigger achievement check
        NotificationCenter.default.post(name: NSNotification.Name("CheckAchievements"), object: nil)
    }
    
    func isHabitCompleted(_ habit: Habit, for date: Date = Date()) -> Bool {
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: date)
        
        return completions.contains { completion in
            completion.habitId == habit.id &&
            completion.isCompleted &&
            calendar.isDate(completion.date, inSameDayAs: startOfDay)
        }
    }
    
    func getCompletionCount(for date: Date) -> Int {
        let calendar = Calendar.current
        let startOfDay = calendar.startOfDay(for: date)
        
        return completions.filter { completion in
            completion.isCompleted &&
            calendar.isDate(completion.date, inSameDayAs: startOfDay)
        }.count
    }
    
    private func calculateStreak() {
        let calendar = Calendar.current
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
        
        currentStreak = streak
        DataManager.shared.updateUserStreak(streak)
    }
    
    private func checkForRewards() {
        // Unlock new girl every 7 days
        if currentStreak > 0 && currentStreak % 7 == 0 {
            let girlId = (currentStreak / 7) % 10 + 1
            DataManager.shared.unlockGirl(id: girlId)
        }
    }
}
