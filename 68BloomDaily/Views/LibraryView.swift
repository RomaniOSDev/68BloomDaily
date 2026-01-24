//
//  LibraryView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import SwiftUI

struct LibraryView: View {
    @StateObject private var viewModel = LibraryViewModel()
    
    var body: some View {
        ScrollView {
                VStack(spacing: 24) {
                    // Category Filter
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            CategoryFilterButton(
                                title: "All",
                                isSelected: viewModel.selectedCategory == nil
                            ) {
                                viewModel.selectedCategory = nil
                            }
                            
                            ForEach(ArticleCategory.allCases, id: \.self) { category in
                                CategoryFilterButton(
                                    title: category.rawValue,
                                    isSelected: viewModel.selectedCategory == category
                                ) {
                                    viewModel.selectedCategory = category
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                    }
                    .padding(.top, 10)
                    
                    // Articles by Category
                    LazyVStack(spacing: 20) {
                        ForEach(Array(viewModel.articlesByCategory.keys.sorted(by: { $0.rawValue < $1.rawValue })), id: \.self) { category in
                            if let articles = viewModel.articlesByCategory[category], !articles.isEmpty {
                                VStack(alignment: .leading, spacing: 12) {
                                    Text(category.rawValue)
                                        .font(.system(size: 20, weight: .semibold))
                                        .foregroundColor(.bloomPrimary)
                                        .padding(.horizontal, 20)
                                    
                                    ForEach(articles) { article in
                                        NavigationLink(destination: ArticleDetailView(article: article)) {
                                            ArticleCard(article: article)
                                        }
                                    }
                                }
                            }
                        }
                    }
                    .padding(.bottom, 20)
                }
            }
            .background(Color.bloomBackground)
            .navigationTitle("Library")
            .navigationBarTitleDisplayMode(.large)
    }
}

struct CategoryFilterButton: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 14, weight: .medium))
                .foregroundColor(isSelected ? .white : .bloomPrimary)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(isSelected ? Color.bloomAccent : Color.white)
                .cornerRadius(20)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.bloomAccent, lineWidth: isSelected ? 0 : 1)
                )
        }
    }
}

struct ArticleCard: View {
    let article: Article
    
    var body: some View {
        HStack(spacing: 16) {
            if let imageName = article.imageName {
                Image(imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 100, height: 100)
                    .clipped()
                    .cornerRadius(12)
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text(article.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.bloomPrimary)
                    .lineLimit(2)
                
                HStack {
                    Text(article.category.rawValue)
                        .font(.system(size: 12))
                        .foregroundColor(.bloomAccent)
                    
                    Spacer()
                    
                    Text("\(article.readTime) min read")
                        .font(.system(size: 12))
                        .foregroundColor(.gray)
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
                .font(.system(size: 14))
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
        .padding(.horizontal, 20)
    }
}

#Preview {
    LibraryView()
}
