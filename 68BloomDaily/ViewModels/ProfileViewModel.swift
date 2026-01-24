//
//  ProfileViewModel.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation
import Combine

class ProfileViewModel: ObservableObject {
    @Published var profile: UserProfile
    @Published var unlockedGirls: [Girl] = []
    
    init() {
        self.profile = DataManager.shared.getUserProfile()
        loadUnlockedGirls()
    }
    
    func loadUnlockedGirls() {
        unlockedGirls = DataManager.shared.getUnlockedGirls()
    }
    
    func updateName(_ name: String) {
        profile.name = name
        DataManager.shared.saveUserProfile(profile)
    }
    
    func toggleNotifications() {
        profile.notificationsEnabled.toggle()
        DataManager.shared.saveUserProfile(profile)
    }
    
    func refreshStats() {
        profile = DataManager.shared.getUserProfile()
        loadUnlockedGirls()
    }
}
