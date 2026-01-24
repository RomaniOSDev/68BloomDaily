//
//  DataManager.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import Foundation

class DataManager {
    static let shared = DataManager()
    
    private let userDefaults = UserDefaults.standard
    private let profileKey = "userProfile"
    private let completionsKey = "habitCompletions"
    private let customHabitsKey = "customHabits"
    private let achievementsKey = "achievements"
    
    private init() {}
    
    // MARK: - Girls
    
    func getGirl(id: Int) -> Girl {
        let girls = getAllGirls()
        return girls.first { $0.id == id } ?? girls[0]
    }
    
    func getAllGirls() -> [Girl] {
        return [
            Girl(id: 1, imageName: "girl1", description: "Fresh morning look with natural makeup and soft waves. Perfect for everyday confidence.", makeupArtist: "Emma Style", stylist: "Sophie Fashion"),
            Girl(id: 2, imageName: "girl2", description: "Elegant evening glamour with bold lips and structured hair. Embrace your inner diva.", makeupArtist: "Luna Beauty", stylist: "Mia Glamour"),
            Girl(id: 3, imageName: "girl3", description: "Bohemian chic with flowing hair and earthy tones. Free-spirited beauty.", makeupArtist: "Zoe Natural", stylist: "Aria Boho"),
            Girl(id: 4, imageName: "girl4", description: "Professional power look with clean lines and sophisticated style. Own your confidence.", makeupArtist: "Grace Professional", stylist: "Olivia Corporate"),
            Girl(id: 5, imageName: "girl5", description: "Romantic soft glam with pink hues and delicate accessories. Celebrate your femininity.", makeupArtist: "Rose Romantic", stylist: "Lily Delicate"),
            Girl(id: 6, imageName: "girl6", description: "Bold and vibrant with statement colors and modern cuts. Dare to stand out.", makeupArtist: "Violet Bold", stylist: "Ruby Statement"),
            Girl(id: 7, imageName: "girl7", description: "Minimalist beauty with clean skin and simple elegance. Less is more.", makeupArtist: "Iris Minimal", stylist: "Pearl Simple"),
            Girl(id: 8, imageName: "girl8", description: "Vintage inspired with retro waves and classic red lips. Timeless elegance.", makeupArtist: "Daisy Vintage", stylist: "Violet Classic"),
            Girl(id: 9, imageName: "girl9", description: "Sporty chic with natural glow and active lifestyle vibe. Beauty in motion.", makeupArtist: "Sunny Active", stylist: "Sky Sporty"),
            Girl(id: 10, imageName: "girl10", description: "Artistic expression with creative makeup and unique styling. Your canvas, your rules.", makeupArtist: "Artistic Maya", stylist: "Creative Luna")
        ]
    }
    
    func getUnlockedGirls() -> [Girl] {
        let profile = getUserProfile()
        var girls = getAllGirls()
        for i in 0..<girls.count {
            girls[i].isUnlocked = profile.unlockedGirlIds.contains(girls[i].id)
        }
        return girls.filter { $0.isUnlocked }
    }
    
    func unlockGirl(id: Int) {
        var profile = getUserProfile()
        if !profile.unlockedGirlIds.contains(id) {
            profile.unlockedGirlIds.append(id)
            saveUserProfile(profile)
            // Trigger achievement check
            NotificationCenter.default.post(name: NSNotification.Name("CheckAchievements"), object: nil)
        }
    }
    
    // MARK: - Articles
    
    func getAllArticles() -> [Article] {
        return [
            Article(id: UUID(uuidString: "00000000-0000-0000-0000-000000000001") ?? UUID(),
                   title: "Morning Ritual for Glowing Skin",
                   category: .skincare,
                   content: "<h3>Proper Cleansing is the Foundation</h3><p>Morning cleansing should be gentle. Use a sulfate-free foam or gel cleanser. Your skin has been recovering overnight, don't strip it aggressively.</p><h3>Toning – A Step You Can't Skip</h3><p>Toner restores pH balance and prepares skin for further care. Choose alcohol-free toners with hyaluronic acid or vitamin C.</p><h3>Final Step – Moisturizing and Protection</h3><p>Day cream should be lightweight. And always – SPF 30+! This is the main anti-aging care.</p>",
                   imageName: "girl1",
                   readTime: 4),
            
            Article(id: UUID(uuidString: "00000000-0000-0000-0000-000000000002") ?? UUID(),
                   title: "Nutrition for Inner Radiance",
                   category: .health,
                   content: "<h3>Foods That Make Your Skin Glow</h3><p>Avocados, walnuts, and olive oil contain healthy fats that maintain skin elasticity. Berries are rich in antioxidants that fight free radicals.</p><h3>Hydration is Key</h3><p>Start your day with a glass of warm water with lemon. Aim for 2 liters of water daily – it helps eliminate toxins and keeps skin hydrated.</p><h3>What to Avoid</h3><p>Excessive sugar and processed foods can cause inflammation and breakouts. Listen to your body's reactions to different foods.</p>",
                   imageName: "girl2",
                   readTime: 5),
            
            Article(id: UUID(uuidString: "00000000-0000-0000-0000-000000000003") ?? UUID(),
                   title: "Quick Makeup for Busy Mornings",
                   category: .makeup,
                   content: "<h3>5-Minute Fresh Face</h3><p>1. Tinted moisturizer with SPF instead of foundation.<br>2. Cream blush on cheeks and eyelids.<br>3. Tinted brow gel.<br>4. Mascara.<br>5. Lip balm or tint.</p><h3>Products That Do Double Duty</h3><p>Multi-use sticks are your best friends. A cream product can work as blush, eyeshadow, and lip color – creating a harmonious look in seconds.</p>",
                   imageName: "girl3",
                   readTime: 3),
            
            Article(id: UUID(uuidString: "00000000-0000-0000-0000-000000000004") ?? UUID(),
                   title: "Self-Care Beyond Skincare",
                   category: .psychology,
                   content: "<h3>Beauty Starts Within</h3><p>How you feel affects how you look. Stress shows on your face through tension, tired eyes, and dull skin.</p><h3>Daily Mindfulness Practices</h3><p>• Morning gratitude journaling<br>• 5-minute breathing meditation<br>• Digital detox before bed<br>• Positive affirmations in the mirror</p><h3>The Power of 'No'</h3><p>Setting boundaries is self-care. Protect your energy and time – it reflects in your confidence and presence.</p>",
                   imageName: "girl4",
                   readTime: 6),
            
            Article(id: UUID(uuidString: "00000000-0000-0000-0000-000000000005") ?? UUID(),
                   title: "Evening Skincare Routine",
                   category: .skincare,
                   content: "<h3>Double Cleansing Method</h3><p>1. Oil-based cleanser removes makeup and sunscreen.<br>2. Water-based cleanser cleans skin without stripping.</p><h3>Active Ingredients for Night</h3><p>Retinol, peptides, and AHAs work best at night when skin repairs itself. Start with low concentrations 2-3 times a week.</p><h3>The Importance of Sleep for Skin</h3><p>7-8 hours of quality sleep is when skin cells regenerate most actively. Silk pillowcases reduce friction and creases.</p>",
                   imageName: "girl5",
                   readTime: 5),
            
            Article(id: UUID(uuidString: "00000000-0000-0000-0000-000000000006") ?? UUID(),
                   title: "Finding Your Signature Scent",
                   category: .makeup,
                   content: "<h3>Perfume Families Explained</h3><p>• Floral: romantic and feminine<br>• Oriental: warm and spicy<br>• Fresh: clean and aquatic<br>• Woody: earthy and sophisticated</p><h3>How to Test Perfumes Properly</h3><p>Spray on wrist, wait 10 minutes for the dry-down. Test maximum 3 scents at once to avoid olfactory fatigue.</p><h3>Seasonal Rotation</h3><p>Light florals and citrus for spring/summer. Warm orientals and woods for fall/winter. Your scent should complement your energy.</p>",
                   imageName: "girl6",
                   readTime: 4),
            
            Article(id: UUID(uuidString: "00000000-0000-0000-0000-000000000007") ?? UUID(),
                   title: "Cycle Syncing for Energy Management",
                   category: .health,
                   content: "<h3>Understanding Your Hormonal Phases</h3><p>Follicular (days 1-14): High energy, ideal for new projects.<br>Ovulation (days 14-16): Peak social energy.<br>Luteal (days 17-28): Turning inward, self-care time.<br>Menstrual (days 1-5): Rest and reflection.</p><h3>Adjusting Your Routine</h3><p>Schedule intense workouts in follicular phase, gentle yoga during luteal. Your skin care needs change too – more hydration pre-period.</p>",
                   imageName: "girl7",
                   readTime: 7),
            
            Article(id: UUID(uuidString: "00000000-0000-0000-0000-000000000008") ?? UUID(),
                   title: "Confidence Through Posture",
                   category: .psychology,
                   content: "<h3>How Posture Affects Mood</h3><p>Standing tall with shoulders back increases testosterone (confidence) and decreases cortisol (stress). Try the 'power pose' for 2 minutes before important events.</p><h3>Daily Alignment Exercises</h3><p>• Wall angels: 10 reps daily<br>• Chin tucks for tech neck<br>• Shoulder blade squeezes<br>• Conscious breathing with straight back</p><h3>Carrying Yourself with Grace</h3><p>Confidence isn't loud. It's in how you occupy space, make eye contact, and move with intention.</p>",
                   imageName: "girl8",
                   readTime: 5),
            
            Article(id: UUID(uuidString: "00000000-0000-0000-0000-000000000009") ?? UUID(),
                   title: "SPF: Myths and Facts",
                   category: .skincare,
                   content: "<h3>Common SPF Misconceptions</h3><p>\"I don't need SPF on cloudy days\" – FALSE. 80% of UV rays penetrate clouds.<br>\"My foundation has SPF\" – NOT ENOUGH. You need 1/4 teaspoon for face alone.</p><h3>Choosing the Right Protection</h3><p>• Chemical vs. mineral filters<br>• SPF 30 blocks 97% UVB, SPF 50 blocks 98%<br>• Reapplication every 2 hours when outdoors</p><h3>Sunscreen for Different Skin Types</h3><p>Oily skin: gel or fluid textures. Dry skin: creamy formulas. Sensitive skin: mineral/physical sunscreens.</p>",
                   imageName: "girl9",
                   readTime: 6),
            
            Article(id: UUID(uuidString: "00000000-0000-0000-0000-000000000010") ?? UUID(),
                   title: "Building a Capsule Wardrobe",
                   category: .makeup,
                   content: "<h3>The 80/20 Rule of Wardrobe</h3><p>80% neutral basics, 20% statement pieces. Start with: white tee, black pants, blazer, jeans, little black dress, trench coat.</p><h3>Color Analysis Simplified</h3><p>• Warm seasons (Spring/Autumn): gold jewelry suits you<br>• Cool seasons (Summer/Winter): silver jewelry looks better<br>• Find your most complimented color and build around it</p><h3>Sustainable Fashion Mindset</h3><p>Quality over quantity. Ask: \"Will I wear this 30 times?\" before purchasing. Clothes should reflect your authentic self, not trends.</p>",
                   imageName: "girl10",
                   readTime: 8)
        ]
    }
    
    func getTrendingArticles() -> [Article] {
        let all = getAllArticles()
        return Array(all.shuffled().prefix(3))
    }
    
    // MARK: - Habits
    
    func getDefaultHabits() -> [Habit] {
        return [
            Habit(title: "Drank 2 liters of water", emoji: "💧", description: "Stay hydrated for glowing skin", isCustom: false),
            Habit(title: "Evening skin cleansing", emoji: "🧖‍♀️", description: "Remove makeup and cleanse your face", isCustom: false),
            Habit(title: "Applied SPF cream", emoji: "☀️", description: "Protect your skin from UV rays", isCustom: false),
            Habit(title: "15 minutes of stretching", emoji: "🧘‍♀️", description: "Relax your body and mind", isCustom: false),
            Habit(title: "Evening skincare routine", emoji: "✨", description: "Mask, face massage, or treatment", isCustom: false)
        ]
    }
    
    func getAllHabits() -> [Habit] {
        let defaultHabits = getDefaultHabits()
        let customHabits = getCustomHabits()
        return defaultHabits + customHabits
    }
    
    func getCustomHabits() -> [Habit] {
        if let data = userDefaults.data(forKey: customHabitsKey),
           let habits = try? JSONDecoder().decode([Habit].self, from: data) {
            return habits
        }
        return []
    }
    
    func saveCustomHabit(_ habit: Habit) {
        var habits = getCustomHabits()
        habits.append(habit)
        saveCustomHabits(habits)
    }
    
    func saveCustomHabits(_ habits: [Habit]) {
        if let data = try? JSONEncoder().encode(habits) {
            userDefaults.set(data, forKey: customHabitsKey)
        }
    }
    
    func deleteCustomHabit(_ habitId: UUID) {
        var habits = getCustomHabits()
        habits.removeAll { $0.id == habitId }
        saveCustomHabits(habits)
    }
    
    // MARK: - Habit Completions
    
    func getHabitCompletions() -> [HabitCompletion] {
        if let data = userDefaults.data(forKey: completionsKey),
           let completions = try? JSONDecoder().decode([HabitCompletion].self, from: data) {
            return completions
        }
        return []
    }
    
    func saveHabitCompletions(_ completions: [HabitCompletion]) {
        if let data = try? JSONEncoder().encode(completions) {
            userDefaults.set(data, forKey: completionsKey)
        }
    }
    
    // MARK: - User Profile
    
    func getUserProfile() -> UserProfile {
        if let data = userDefaults.data(forKey: profileKey),
           let profile = try? JSONDecoder().decode(UserProfile.self, from: data) {
            return profile
        }
        return UserProfile()
    }
    
    func saveUserProfile(_ profile: UserProfile) {
        if let data = try? JSONEncoder().encode(profile) {
            userDefaults.set(data, forKey: profileKey)
        }
    }
    
    func updateUserStreak(_ streak: Int) {
        var profile = getUserProfile()
        profile.currentStreak = streak
        if streak > profile.bestStreak {
            profile.bestStreak = streak
        }
        saveUserProfile(profile)
    }
    
    func markArticleAsRead() {
        var profile = getUserProfile()
        profile.totalArticlesRead += 1
        saveUserProfile(profile)
        // Trigger achievement check
        NotificationCenter.default.post(name: NSNotification.Name("CheckAchievements"), object: nil)
    }
    
    // MARK: - Achievements
    
    func getAllAchievements() -> [Achievement] {
        if let data = userDefaults.data(forKey: achievementsKey),
           let achievements = try? JSONDecoder().decode([Achievement].self, from: data) {
            return achievements
        }
        // Return default achievements if none saved
        return getDefaultAchievements()
    }
    
    func getDefaultAchievements() -> [Achievement] {
        return [
            // Streak Achievements
            Achievement(id: "streak_3", title: "Getting Started", description: "Complete rituals for 3 days in a row", emoji: "🔥", type: .streak, requirement: 3),
            Achievement(id: "streak_7", title: "Week Warrior", description: "Complete rituals for 7 days in a row", emoji: "💪", type: .streak, requirement: 7),
            Achievement(id: "streak_14", title: "Two Week Champion", description: "Complete rituals for 14 days in a row", emoji: "⭐", type: .streak, requirement: 14),
            Achievement(id: "streak_30", title: "Monthly Master", description: "Complete rituals for 30 days in a row", emoji: "👑", type: .streak, requirement: 30),
            Achievement(id: "streak_100", title: "Century Club", description: "Complete rituals for 100 days in a row", emoji: "🏆", type: .streak, requirement: 100),
            
            // Rituals Achievements
            Achievement(id: "rituals_10", title: "First Steps", description: "Complete 10 rituals", emoji: "👣", type: .rituals, requirement: 10),
            Achievement(id: "rituals_50", title: "Ritual Regular", description: "Complete 50 rituals", emoji: "✨", type: .rituals, requirement: 50),
            Achievement(id: "rituals_100", title: "Century of Care", description: "Complete 100 rituals", emoji: "💎", type: .rituals, requirement: 100),
            Achievement(id: "rituals_500", title: "Ritual Master", description: "Complete 500 rituals", emoji: "🌟", type: .rituals, requirement: 500),
            
            // Articles Achievements
            Achievement(id: "articles_5", title: "Knowledge Seeker", description: "Read 5 articles", emoji: "📚", type: .articles, requirement: 5),
            Achievement(id: "articles_10", title: "Well Read", description: "Read 10 articles", emoji: "📖", type: .articles, requirement: 10),
            Achievement(id: "articles_25", title: "Expert Learner", description: "Read 25 articles", emoji: "🎓", type: .articles, requirement: 25),
            Achievement(id: "articles_all", title: "Complete Library", description: "Read all articles", emoji: "📚", type: .articles, requirement: 10),
            
            // Photos Achievements
            Achievement(id: "photos_1", title: "First Unlock", description: "Unlock your first photo", emoji: "🖼️", type: .photos, requirement: 1),
            Achievement(id: "photos_5", title: "Photo Collector", description: "Unlock 5 photos", emoji: "📸", type: .photos, requirement: 5),
            Achievement(id: "photos_all", title: "Complete Collection", description: "Unlock all 10 photos", emoji: "🎨", type: .photos, requirement: 10),
            
            // Milestones
            Achievement(id: "first_ritual", title: "First Ritual", description: "Complete your very first ritual", emoji: "🎉", type: .milestones, requirement: 1),
            Achievement(id: "week_complete", title: "Perfect Week", description: "Complete all rituals for a full week", emoji: "📅", type: .milestones, requirement: 7),
            Achievement(id: "month_complete", title: "Perfect Month", description: "Complete all rituals for a full month", emoji: "🗓️", type: .milestones, requirement: 30),
            Achievement(id: "all_photos", title: "Gallery Master", description: "Unlock every photo in the collection", emoji: "🏅", type: .milestones, requirement: 10)
        ]
    }
    
    func saveAchievements(_ achievements: [Achievement]) {
        if let data = try? JSONEncoder().encode(achievements) {
            userDefaults.set(data, forKey: achievementsKey)
        }
    }
    
    func unlockAchievement(_ achievementId: String) {
        var achievements = getAllAchievements()
        if let index = achievements.firstIndex(where: { $0.id == achievementId }) {
            achievements[index].isUnlocked = true
            achievements[index].unlockedDate = Date()
            saveAchievements(achievements)
        }
    }
}
