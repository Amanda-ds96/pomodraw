//
//  Prompt.swift
//  Pomodraw
//
//  Created by cabsss on 17/04/26.
//

import Foundation

struct Prompt {
    let title: String
    let content: String
    
}

struct promptSession {
    let prompts: [Prompt]
}

let session0 = Prompt(title: "Get ready", content: "Your prompt will be ready when you start")

let session1 = promptSession(prompts: [
    Prompt(title: "Creativity & Concepts", content: "An object from your desk reimagined as a giant building."),
    Prompt(title: "Nature & Environments", content: "A single tree in a storm (Focus on movement and dynamic lines)."),
    Prompt(title: "Refine", content: "Take a moment to improve your drawings. Fix parts, adjust shapes, or add simple details.")
])

let session2 = promptSession(prompts: [
    Prompt(title: "Creativity & Concepts", content: "A 'steampunk' version of a modern gadget."),
    Prompt(title: "Characters & Anatomy", content: "A hand holding a delicate object (Focus on grip and finger joints).")
])

let session3 = promptSession(prompts: [
    Prompt(title: "Creativity & Concepts", content: "A hybrid animal (e.g., a fox mixed with an owl)."),
    Prompt(title: "Objects & Textures", content: "A single piece of fruit, cut in half (Focus on organic textures).")
])

let session4 = promptSession(prompts: [
    Prompt(title: "Creativity & Concepts", content: "A person’s silhouette filled with a galaxy."),
    Prompt(title: "Objects & Textures", content: "A glass of water (Focus on transparency and refraction).")
])


let sessions = [session1, session2, session3, session4]

let randomSession = sessions.randomElement()

let firstPrompt = randomSession?.prompts[0]

let secondPrompt = randomSession?.prompts[1]

let thirdPrompt = session1.prompts[2]
