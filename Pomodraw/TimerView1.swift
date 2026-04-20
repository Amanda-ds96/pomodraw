//
//  TimerView1.swift
//  Pomodraw
//
//  Created by cabsss on 19/04/26.
//

import SwiftUI

enum Phase {
    case ready
    case showingPrompt
    case finished
}

struct TimerView1: View {
    var body: some View {
        
        @State var currentSessionIndex = 0
        @State var currentPromptIndex = 0
        @State var phase: Phase = .ready
        
        var currentPrompt: Prompt {
            sessions[currentSessionIndex].prompts[currentPromptIndex]
        }

        NavigationStack {
            
            ZStack {
                
                //Background
                Rectangle()
                    .fill(Color.yellow.opacity(0.3))
                    .frame(height: 280)
                    .frame(maxHeight: .infinity, alignment: .bottom)
                    .edgesIgnoringSafeArea(.all)
                    
                
                //Content
                VStack {
                    
                    HStack {
                        Text("Pomodrawing")
                            .font(.largeTitle)
                            .bold()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .padding(25)
                        
                        Button(action: {}) {
                            Image(systemName: "info.circle")
                                .font(.title)
                                .foregroundColor(.orange)
                                .padding(20)
                        }
                    }
                    Spacer()
                        .frame(height: 15)
                    
                    
                //Prompt
                    Text(firstPrompt?.title ?? "")
                        .font(Font.system(size: 20))
                        .bold()
                    
                    Text(firstPrompt?.content ?? "")
                        .multilineTextAlignment(.center)
                        .frame(width: 350, height: 40)
                        .padding(5)
                    
                    Spacer()
                        .frame(height: 35)
                    
                    Picker("round", selection: .constant(0)) {
                        Text("Quick").tag(0)
                        Text("Classic").tag(1)
                    }
                    .pickerStyle(.segmented)
                    .frame(width: 350)
                    
                    Spacer()
                        .frame(height: 45)
                    
                //Timer
                    Text("10:00")
                        .fontDesign(Font.Design.rounded)
                        .font(Font.system(size: 70))
                        .bold()
                    
                    Button(action: {}) {
                        Text("START")
                            .font(.title)
                            .fontDesign(Font.Design.rounded)
                            .bold(true)
                            .foregroundStyle(.black)
                            .opacity(0.6)
                            .padding(.horizontal, 30)
                            .padding(.vertical, 8)
                            .background(.yellow)
                            .clipShape(Capsule())
                        
                    }
                    
                //History
                    Spacer()
                        .frame(height: 70)
                    
                    HStack {
                        Text("Prompt Title #1")
                            .frame(width: .infinity)
                            .font(Font.system(size: 17))
                            .bold()
                        
                        Spacer()
                        
                        Button(action: {}) {
                            Image(systemName: "camera.fill")
                                .font(.headline)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 25)
                    .padding(.vertical, 10)
                    
                    Divider()
                    
                    HStack {
                        Text("Prompt Title #2")
                            .frame(width: .infinity)
                            .font(Font.system(size: 17))
                            .bold()
                        
                        Spacer()
                        
                        Button(action: {}) {
                            Image(systemName: "camera.fill")
                                .font(.headline)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 25)
                    .padding(.vertical, 10)
                    
                    Divider()
                    
                    HStack {
                        Text("Prompt Title #3")
                            .frame(width: .infinity)
                            .font(Font.system(size: 17))
                            .bold()
                        
                        Spacer()
                        
                        Button(action: {}) {
                            Image(systemName: "camera.fill")
                                .font(.headline)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 25)
                    .padding(.vertical, 10)
                    
                    Divider()
                    
                }
                .frame(maxHeight: .infinity, alignment: .top)
                
            }
        }
    }
}

#Preview {
    TimerView1()
}
