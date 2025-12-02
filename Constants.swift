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
    static let trendingTVString = "Trending TV"
    static let topRatedMovieString = "Top Rated Movies"
    static let topRatedTVString = "Top Rated TV"
    static let movieSearchString = "Movie Search"
    static let tvSearchString = "TV Search"
    static let moviePlaceHolderString = "Search for a Movie"
    static let tvPlaceHolderString = "Search for a TV Show"
    
    static let homeIconString: String = "house"
    static let upcomingIconString: String = "play.circle"
    static let searchIconString: String = "magnifyingglass"
    static let downloadIconString: String = "arrow.down.to.line"
    static let tvIconString = "tv"
    static let movieIconString = "movieclapper"
    
    static let testTitleURL = "https://i0.wp.com/picjumbo.com/wp-content/uploads/sunset-wallpaper-free-image.jpeg?w=600&quality=80"
    static let testTitleURL2 = "https://cdn.pixabay.com/photo/2023/09/29/20/22/ai-generated-8284522_1280.png"
    static let testTitleURL3 = "https://cdn.pixabay.com/photo/2024/05/09/16/35/ai-generated-8751441_1280.png"
    
    static let posterURLStart = "https://image.tmdb.org/t/p/w500"
    
    static func addPosterPath(to titles: inout[Title]){
        for index in titles.indices{
            if let path = titles[index].posterPath{
                titles[index].posterPath = Constants.posterURLStart + path
            }
        }
    }
    
}

enum YoutubeURLStrings: String {
    case trailer = "trailer"
    case queryShorten = "q"
    case space = " "
    case key = "key"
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
