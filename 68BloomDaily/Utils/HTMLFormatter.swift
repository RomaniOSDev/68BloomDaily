//
//  HTMLFormatter.swift
//  68BloomDaily
//
//  Created by Ромanglavackij on 24.01.2026.
//

import SwiftUI
import Foundation

struct HTMLText: View {
    let html: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            ForEach(parseHTML(html), id: \.id) { element in
                element.view
            }
        }
    }
    
    private func parseHTML(_ html: String) -> [HTMLElement] {
        var elements: [HTMLElement] = []
        
        // Split by h3 tags first
        let h3Pattern = "<h3>(.*?)</h3>"
        let h3Regex = try? NSRegularExpression(pattern: h3Pattern, options: [])
        let nsString = html as NSString
        let h3Matches = h3Regex?.matches(in: html, options: [], range: NSRange(location: 0, length: nsString.length)) ?? []
        
        var lastIndex = 0
        for match in h3Matches {
            // Add paragraph before heading if exists
            if match.range.location > lastIndex {
                let paragraphRange = NSRange(location: lastIndex, length: match.range.location - lastIndex)
                let paragraphText = nsString.substring(with: paragraphRange)
                let cleaned = cleanHTML(paragraphText)
                if !cleaned.isEmpty {
                    elements.append(HTMLElement(type: .paragraph, content: cleaned))
                }
            }
            
            // Add heading
            let headingRange = match.range(at: 1)
            let headingText = nsString.substring(with: headingRange)
            let cleanedHeading = cleanHTML(headingText)
            if !cleanedHeading.isEmpty {
                elements.append(HTMLElement(type: .heading, content: cleanedHeading))
            }
            
            lastIndex = match.range.location + match.range.length
        }
        
        // Add remaining paragraph after last heading
        if lastIndex < nsString.length {
            let paragraphRange = NSRange(location: lastIndex, length: nsString.length - lastIndex)
            let paragraphText = nsString.substring(with: paragraphRange)
            let cleaned = cleanHTML(paragraphText)
            if !cleaned.isEmpty {
                elements.append(HTMLElement(type: .paragraph, content: cleaned))
            }
        }
        
        // If no headings found, treat entire content as paragraph
        if elements.isEmpty {
            let cleaned = cleanHTML(html)
            if !cleaned.isEmpty {
                elements.append(HTMLElement(type: .paragraph, content: cleaned))
            }
        }
        
        return elements
    }
    
    private func cleanHTML(_ html: String) -> String {
        var cleaned = html
        
        // Remove paragraph tags but keep content
        cleaned = cleaned.replacingOccurrences(of: "<p>", with: "")
        cleaned = cleaned.replacingOccurrences(of: "</p>", with: "\n\n")
        
        // Replace <br> tags with newlines
        cleaned = cleaned.replacingOccurrences(of: "<br>", with: "\n", options: .caseInsensitive)
        cleaned = cleaned.replacingOccurrences(of: "<br/>", with: "\n", options: .caseInsensitive)
        cleaned = cleaned.replacingOccurrences(of: "<br />", with: "\n", options: .caseInsensitive)
        
        // Remove any remaining HTML tags
        let tagPattern = "<[^>]+>"
        if let regex = try? NSRegularExpression(pattern: tagPattern, options: []) {
            cleaned = regex.stringByReplacingMatches(in: cleaned, options: [], range: NSRange(location: 0, length: cleaned.utf16.count), withTemplate: "")
        }
        
        // Decode HTML entities
        cleaned = cleaned.replacingOccurrences(of: "&nbsp;", with: " ")
        cleaned = cleaned.replacingOccurrences(of: "&quot;", with: "\"")
        cleaned = cleaned.replacingOccurrences(of: "&amp;", with: "&")
        cleaned = cleaned.replacingOccurrences(of: "&lt;", with: "<")
        cleaned = cleaned.replacingOccurrences(of: "&gt;", with: ">")
        cleaned = cleaned.replacingOccurrences(of: "&#39;", with: "'")
        
        return cleaned.trimmingCharacters(in: .whitespacesAndNewlines)
    }
}

struct HTMLElement: Identifiable {
    let id = UUID()
    let type: ElementType
    let content: String
    
    enum ElementType {
        case heading
        case paragraph
        case lineBreak
    }
    
    var view: some View {
        Group {
            switch type {
            case .heading:
                Text(content)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.bloomPrimary)
                    .padding(.top, 8)
            case .paragraph:
                Text(content)
                    .font(.system(size: 16, weight: .regular))
                    .foregroundColor(.black)
                    .lineSpacing(6)
                    .fixedSize(horizontal: false, vertical: true)
            case .lineBreak:
                Text("\n")
            }
        }
    }
}
