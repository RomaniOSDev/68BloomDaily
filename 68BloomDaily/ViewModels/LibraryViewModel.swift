//
//  LibraryViewModel.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation
import Combine

class LibraryViewModel: ObservableObject {
    @Published var articles: [Article] = []
    @Published var selectedCategory: ArticleCategory? = nil
    
    init() {
        loadArticles()
    }
    
    func loadArticles() {
        articles = DataManager.shared.getAllArticles()
    }
    
    var filteredArticles: [Article] {
        if let category = selectedCategory {
            return articles.filter { $0.category == category }
        }
        return articles
    }
    
    var articlesByCategory: [ArticleCategory: [Article]] {
        Dictionary(grouping: filteredArticles, by: { $0.category })
    }
}
