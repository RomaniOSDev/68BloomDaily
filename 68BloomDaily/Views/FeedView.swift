//
//  FeedView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import SwiftUI
import Combine

struct FeedView: View {
    @StateObject private var viewModel = FeedViewModel()
    @State private var profile = DataManager.shared.getUserProfile()
    
    var body: some View {
        ScrollView {
                VStack(spacing: 24) {
                    // Header with greeting and quote
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Hello, \(profile.name)!")
                            .font(.system(size: 28, weight: .bold))
                            .foregroundColor(.bloomPrimary)
                        
                        Text(viewModel.motivationalQuote)
                            .font(.system(size: 16, weight: .regular))
                            .foregroundColor(.gray)
                            .italic()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    
                    // Photo of the Day
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Photo of the Day")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundColor(.bloomPrimary)
                            .padding(.horizontal, 20)
                        
                        ZStack(alignment: .bottom) {
                            Image(viewModel.dailyGirl.imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(height: 400)
                                .clipped()
                                .cornerRadius(16)
                            
                            // Description overlay
                            VStack(alignment: .leading, spacing: 4) {
                                Text(viewModel.dailyGirl.description)
                                    .font(.system(size: 14, weight: .medium))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 12)
                                    .background(
                                        LinearGradient(
                                            gradient: Gradient(colors: [Color.black.opacity(0.7), Color.clear]),
                                            startPoint: .bottom,
                                            endPoint: .top
                                        )
                                    )
                                
                                if let makeupArtist = viewModel.dailyGirl.makeupArtist {
                                    Text("Makeup: \(makeupArtist)")
                                        .font(.system(size: 12))
                                        .foregroundColor(.white.opacity(0.9))
                                        .padding(.horizontal, 16)
                                        .padding(.bottom, 8)
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    
                    // Trending Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Trending Today")
                            .font(.system(size: 22, weight: .semibold))
                            .foregroundColor(.bloomPrimary)
                            .padding(.horizontal, 20)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 16) {
                                ForEach(viewModel.trendingArticles) { article in
                                    NavigationLink(destination: ArticleDetailView(article: article)) {
                                        TrendingArticleCard(article: article)
                                    }
                                }
                            }
                            .padding(.horizontal, 20)
                        }
                    }
                    
                    // My Progress Button
                    NavigationLink(destination: RitualsView()) {
                        HStack {
                            Text("My Progress")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                            
                            Spacer()
                            
                            Image(systemName: "arrow.right")
                                .foregroundColor(.white)
                        }
                        .padding(.horizontal, 24)
                        .padding(.vertical, 16)
                        .background(Color.bloomAccent)
                        .cornerRadius(12)
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 20)
                }
            .background(Color.bloomBackground)
        }
        .onAppear {
            profile = DataManager.shared.getUserProfile()
        }
    }
}

struct TrendingArticleCard: View {
    let article: Article
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let imageName = article.imageName {
                Image(imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 200, height: 120)
                    .clipped()
                    .cornerRadius(8)
            }
            
            Text(article.title)
                .font(.system(size: 14, weight: .semibold))
                .foregroundColor(.bloomPrimary)
                .lineLimit(2)
                .frame(width: 200, alignment: .leading)
            
            HStack {
                Text(article.category.rawValue)
                    .font(.system(size: 11))
                    .foregroundColor(.bloomAccent)
                
                Spacer()
                
                Text("\(article.readTime) min")
                    .font(.system(size: 11))
                    .foregroundColor(.gray)
            }
            .frame(width: 200)
        }
        .frame(width: 200)
        .padding(12)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    FeedView()
}
