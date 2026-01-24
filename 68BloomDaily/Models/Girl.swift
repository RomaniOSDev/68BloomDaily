//
//  Girl.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation

struct Girl: Identifiable, Codable {
    let id: Int
    let imageName: String
    let description: String
    let makeupArtist: String?
    let stylist: String?
    var isUnlocked: Bool
    
    init(id: Int, imageName: String, description: String, makeupArtist: String? = nil, stylist: String? = nil, isUnlocked: Bool = false) {
        self.id = id
        self.imageName = imageName
        self.description = description
        self.makeupArtist = makeupArtist
        self.stylist = stylist
        self.isUnlocked = isUnlocked
    }
}
