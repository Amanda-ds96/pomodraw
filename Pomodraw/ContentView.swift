//
//  ContentView.swift
//  Pomodraw
//
//  Created by cabsss on 17/04/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        
        TabView {
            TimerView1()
                .tabItem {
                    Label("Timer", systemImage: "timer")
                }
            
            Text("Archive")
                .tabItem {
                    Label("Archive", systemImage: "photo.on.rectangle.angled")
                }
        }
        .tint(.orange)
    }
}

#Preview {
    ContentView()
}
