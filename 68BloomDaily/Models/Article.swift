//
//  Article.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation

enum ArticleCategory: String, Codable, CaseIterable {
    case skincare = "Skincare"
    case health = "Health"
    case makeup = "Makeup & Style"
    case psychology = "Psychology"
}

struct Article: Identifiable, Codable {
    let id: UUID
    let title: String
    let category: ArticleCategory
    let content: String
    let imageName: String?
    let readTime: Int // in minutes
    let date: Date
    
    init(id: UUID = UUID(), title: String, category: ArticleCategory, content: String, imageName: String? = nil, readTime: Int, date: Date = Date()) {
        self.id = id
        self.title = title
        self.category = category
        self.content = content
        self.imageName = imageName
        self.readTime = readTime
        self.date = date
    }
}
