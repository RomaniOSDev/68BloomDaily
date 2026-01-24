//
//  AddHabitView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import SwiftUI

struct AddHabitView: View {
    @ObservedObject var viewModel: RitualsViewModel
    @Binding var isPresented: Bool
    
    @State private var title: String = ""
    @State private var emoji: String = "✨"
    @State private var description: String = ""
    
    private let emojiSuggestions = ["💧", "🧖‍♀️", "☀️", "🧘‍♀️", "✨", "🌙", "🌸", "💆‍♀️", "🏃‍♀️", "📖", "🎨", "🍎", "💤", "🧴", "💄"]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Ritual Details")) {
                    TextField("Title", text: $title, prompt: Text("e.g., Morning meditation").foregroundColor(.gray))
                    
                    TextField("Description", text: $description, prompt: Text("Add a short description").foregroundColor(.gray), axis: .vertical)
                        .lineLimit(3...5)
                }
                
                Section(header: Text("Choose Emoji")) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(emojiSuggestions, id: \.self) { emojiOption in
                                Button(action: {
                                    emoji = emojiOption
                                }) {
                                    Text(emojiOption)
                                        .font(.system(size: 40))
                                        .frame(width: 60, height: 60)
                                        .background(emoji == emojiOption ? Color.bloomAccent.opacity(0.2) : Color.gray.opacity(0.1))
                                        .cornerRadius(12)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 12)
                                                .stroke(emoji == emojiOption ? Color.bloomAccent : Color.clear, lineWidth: 2)
                                        )
                                }
                            }
                        }
                        .padding(.vertical, 8)
                    }
                    
                    TextField("Or type emoji", text: $emoji)
                        .font(.system(size: 24))
                        .multilineTextAlignment(.center)
                }
            }
            .navigationTitle("New Ritual")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        saveHabit()
                    }
                    .fontWeight(.semibold)
                    .disabled(title.isEmpty || emoji.isEmpty)
                }
            }
        }
    }
    
    private func saveHabit() {
        guard !title.isEmpty, !emoji.isEmpty else { return }
        
        let habit = Habit(
            title: title,
            emoji: emoji,
            description: description.isEmpty ? "Your personal ritual" : description,
            isCustom: true
        )
        
        viewModel.addCustomHabit(habit)
        isPresented = false
        
        // Reset fields
        title = ""
        emoji = "✨"
        description = ""
    }
}


#Preview {
    AddHabitView(viewModel: RitualsViewModel(), isPresented: .constant(true))
}
