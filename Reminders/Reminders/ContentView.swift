//
//  ContentView.swift
//  Reminders
//
//  Created by Andrew Cameron on 11/29/26.
//

import SwiftUI

struct ContentView: View {
    @State private var isEditing: Bool = false
    @State private var newReminder: String = ""
    @State private var page: RemindersPage = RemindersPage(
        title: "My Reminders",
        items: [
            Reminder(title: "Finish homework"),
            Reminder(title: "Practice guitar"),
            Reminder(title: "Read a book")
        ],
        color: .blue
    )
    
    var body: some View {
        ZStack {
            LinearGradient(colors: [.white, page.color], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack {
                HStack {
                    Text(page.title)
                    Button {
                        isEditing = true
                    } label: {
                        Image(systemName: "pencil")
                    }
                }
                .foregroundStyle(page.color)
                .font(.title)
                .padding()
                
                List {
                    ForEach($page.items) { $reminder in
                        HStack {
                            Button {
                                reminder.isCompleted.toggle()
                            } label: {
                                Image(systemName: reminder.isCompleted ? "checkmark.circle.fill" : "circle")
                                    .foregroundStyle(page.color)
                            }
                            
                            Text(reminder.title)
                                .strikethrough(reminder.isCompleted)
                                .foregroundStyle(page.color)
                        }
                    }
                    .onDelete { indexSet in
                        page.items.remove(atOffsets: indexSet)
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                
                
                ReminderFooter(
                    newReminder: $newReminder,
                    items: $page.items,
                    color: page.color
                )
            }
            
            .sheet(isPresented: $isEditing) {
                EditSheet(title: $page.title, selectedColor: $page.color)
            }
        }
    }
}
