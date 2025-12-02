//
//  MyMovieApp.swift
//  MyMovies
//
//  Created by Nagachaitanyababusiga on 02/12/25.
//

import SwiftUI
import SwiftData

@main
struct MyMovieApp: App {
    var body: some Scene{
        WindowGroup{
            ContentView()
        }
        .modelContainer(for: Title.self)
    }
}
