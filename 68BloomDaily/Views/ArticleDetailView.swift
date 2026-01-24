//
//  ArticleDetailView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import SwiftUI

struct ArticleDetailView: View {
    let article: Article
    @Environment(\.presentationMode) var presentationMode
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Image
                if let imageName = article.imageName {
                    Image(imageName)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(height: 250)
                        .clipped()
                }
                
                VStack(alignment: .leading, spacing: 16) {
                    // Category and read time
                    HStack {
                        Text(article.category.rawValue)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.bloomAccent)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 6)
                            .background(Color.bloomAccent.opacity(0.1))
                            .cornerRadius(8)
                        
                        Spacer()
                        
                        Text("\(article.readTime) min read")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                    
                    // Title
                    Text(article.title)
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.bloomPrimary)
                    
                    // Content with HTML support
                    HTMLText(html: article.content)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
            }
        }
        .background(Color.bloomBackground)
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: {
                    presentationMode.wrappedValue.dismiss()
                }) {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.bloomPrimary)
                }
            }
        }
        .onAppear {
            DataManager.shared.markArticleAsRead()
        }
    }
}

#Preview {
    NavigationView {
        ArticleDetailView(article: Article(
            title: "Test Article",
            category: .skincare,
            content: "This is a test article content.",
            readTime: 5
        ))
    }
}
