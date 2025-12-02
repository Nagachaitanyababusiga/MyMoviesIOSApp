//
//  Constants.swift
//  MyMovies
//
//  Created by Nagachaitanyababu on 01/12/25.
//

import Foundation
import SwiftUI

struct Constants{
    static let homeString: String = "Home"
    static let upcomingString: String = "Upcoming"
    static let searchString: String = "Search"
    static let downloadString: String = "Download"
    static let playString: String = "Play"
    static let trendingMovieString = "Trending Movies"
    
    static let homeIconString: String = "house"
    static let upcomingIconString: String = "play.circle"
    static let searchIconString: String = "magnifyingglass"
    static let downloadIconString: String = "arrow.down.to.line"
    
    static let testTitleURL = "https://i0.wp.com/picjumbo.com/wp-content/uploads/sunset-wallpaper-free-image.jpeg?w=600&quality=80"
    static let testTitleURL2 = "https://i0.wp.com/picjumbo.com/wp-content/uploads/sunset-wallpaper-free-image.jpeg?w=600&quality=80"
    static let testTitleURL3 = "https://i0.wp.com/picjumbo.com/wp-content/uploads/sunset-wallpaper-free-image.jpeg?w=600&quality=80"
    
}


extension Text {
    func ghostButton()-> some View{
        self
            .frame(width: 100, height: 50)
            .foregroundStyle(.buttonText)
            .bold()
            .background{
                RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(.buttonBorder, lineWidth: 5)
            }
    }
}
