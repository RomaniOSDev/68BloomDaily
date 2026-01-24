//
//  FeedViewModel.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation
import SwiftUI
import Combine

class FeedViewModel: ObservableObject {
    @Published var dailyGirl: Girl
    @Published var trendingArticles: [Article] = []
    @Published var motivationalQuote: String = ""
    
    private let quotes = [
        "Beauty begins the moment you decide to be yourself.",
        "Your beauty is not defined by others, but by how you feel about yourself.",
        "Take care of your body. It's the only place you have to live.",
        "Self-care is giving the world the best of you, instead of what's left of you.",
        "You are beautiful, not despite your uniqueness, but because of it."
    ]
    
    init() {
        // Get girl of the day based on current date
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: Date()) ?? 1
        let girlIndex = (dayOfYear - 1) % 10 + 1
        self.dailyGirl = DataManager.shared.getGirl(id: girlIndex)
        
        // Set random quote
        self.motivationalQuote = quotes.randomElement() ?? quotes[0]
        
        // Load trending articles
        loadTrendingArticles()
    }
    
    private func loadTrendingArticles() {
        trendingArticles = DataManager.shared.getTrendingArticles()
    }
}
