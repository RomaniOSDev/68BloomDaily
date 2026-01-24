//
//  RitualsView.swift
//  68BloomDaily
//
//  Created by Роман Главацкий on 24.01.2026.
//

import SwiftUI

struct RitualsView: View {
    @StateObject private var viewModel = RitualsViewModel()
    @State private var showingAddHabit = false
    
    var body: some View {
        ScrollView {
                VStack(spacing: 24) {
                    // Streak Card
                    VStack(spacing: 12) {
                        Text("Current Streak")
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(.gray)
                        
                        Text("\(viewModel.currentStreak)")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.bloomAccent)
                        
                        Text("days in a row")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                        
                        if viewModel.currentStreak > 0 && viewModel.currentStreak % 7 == 0 {
                            Text("🎉 New photo unlocked!")
                                .font(.system(size: 14, weight: .semibold))
                                .foregroundColor(.bloomAccent)
                                .padding(.top, 4)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 24)
                    .background(
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.bloomAccent.opacity(0.1))
                    )
                    .padding(.horizontal, 20)
                    .padding(.top, 10)
                    
                    // Calendar View
                    VStack(alignment: .leading, spacing: 12) {
                        Text("This Week")
                            .font(.system(size: 20, weight: .semibold))
                            .foregroundColor(.bloomPrimary)
                            .padding(.horizontal, 20)
                        
                        CalendarWeekView(viewModel: viewModel)
                            .padding(.horizontal, 20)
                    }
                    
                    // Habits List
                    VStack(alignment: .leading, spacing: 16) {
                        HStack {
                            Text("Today's Rituals")
                                .font(.system(size: 20, weight: .semibold))
                                .foregroundColor(.bloomPrimary)
                            
                            Spacer()
                            
                            Button(action: {
                                showingAddHabit = true
                            }) {
                                Image(systemName: "plus.circle.fill")
                                    .font(.system(size: 24))
                                    .foregroundColor(.bloomAccent)
                            }
                        }
                        .padding(.horizontal, 20)
                        
                        ForEach(viewModel.habits) { habit in
                            HabitRow(habit: habit, viewModel: viewModel)
                        }
                    }
                    .padding(.bottom, 20)
                }
            }
            .background(Color.bloomBackground)
            .navigationTitle("My Rituals")
            .navigationBarTitleDisplayMode(.large)
            .sheet(isPresented: $showingAddHabit) {
                AddHabitView(viewModel: viewModel, isPresented: $showingAddHabit)
            }
    }
}

struct HabitRow: View {
    let habit: Habit
    @ObservedObject var viewModel: RitualsViewModel
    @State private var showingDeleteAlert = false
    
    var body: some View {
        HStack(spacing: 16) {
            Text(habit.emoji)
                .font(.system(size: 32))
            
            VStack(alignment: .leading, spacing: 4) {
                Text(habit.title)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.bloomPrimary)
                
                Text(habit.description)
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            HStack(spacing: 12) {
                Button(action: {
                    viewModel.toggleHabit(habit)
                }) {
                    Image(systemName: viewModel.isHabitCompleted(habit) ? "checkmark.circle.fill" : "circle")
                        .font(.system(size: 28))
                        .foregroundColor(viewModel.isHabitCompleted(habit) ? .bloomAccent : .gray)
                }
                
                if habit.isCustom {
                    Button(action: {
                        showingDeleteAlert = true
                    }) {
                        Image(systemName: "trash")
                            .font(.system(size: 18))
                            .foregroundColor(.red)
                    }
                }
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
        .padding(.horizontal, 20)
        .alert("Delete Ritual", isPresented: $showingDeleteAlert) {
            Button("Cancel", role: .cancel) { }
            Button("Delete", role: .destructive) {
                viewModel.deleteHabit(habit)
            }
        } message: {
            Text("Are you sure you want to delete \"\(habit.title)\"?")
        }
    }
}

struct CalendarWeekView: View {
    @ObservedObject var viewModel: RitualsViewModel
    let calendar = Calendar.current
    
    var weekDates: [Date] {
        let today = Date()
        let startOfWeek = calendar.date(from: calendar.dateComponents([.yearForWeekOfYear, .weekOfYear], from: today))!
        return (0..<7).compactMap { calendar.date(byAdding: .day, value: $0, to: startOfWeek) }
    }
    
    var body: some View {
        HStack(spacing: 8) {
            ForEach(weekDates, id: \.self) { date in
                VStack(spacing: 8) {
                    Text(calendar.shortWeekdaySymbols[calendar.component(.weekday, from: date) - 1])
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.gray)
                    
                    Text("\(calendar.component(.day, from: date))")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(calendar.isDateInToday(date) ? .bloomAccent : .bloomPrimary)
                    
                    let completionCount = viewModel.getCompletionCount(for: date)
                    if completionCount > 0 {
                        Circle()
                            .fill(Color.bloomAccent)
                            .frame(width: 8, height: 8)
                    } else {
                        Circle()
                            .fill(Color.clear)
                            .frame(width: 8, height: 8)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(calendar.isDateInToday(date) ? Color.bloomAccent.opacity(0.1) : Color.white)
                )
            }
        }
    }
}

#Preview {
    RitualsView()
}
