//
//  viewModel.swift
//  MyMovies
//
//  Created by Nagachaitanyababusiga on 02/12/25.
//

import Foundation

@Observable
class ViewModel{
    enum FetchStatus{
        case notStarted
        case fetching
        case success
        case failed(underlyingError: Error)
    }
    private(set) var homeStatus: FetchStatus = .notStarted
    private(set) var videoIdStatus: FetchStatus = .notStarted
    private(set) var upcomingStatus: FetchStatus = .notStarted
    
    private let dataFetcher = DataFetcher()
    var trendingMovies: [Title] = []
    var trendingTV: [Title] = []
    var topRatedMovies: [Title] = []
    var topRatedTV: [Title]=[]
    var upcomingMovies: [Title]=[]
    var heroTitle: Title = Title.previewTitle[0]
    var videoId = ""
    
    func getTitles() async{
        homeStatus = .fetching
        if trendingMovies.isEmpty{
            
            do {
                async let  trMovies = dataFetcher.fetchTitles(for: "movie", by: "trending")
                async let trTV = dataFetcher.fetchTitles(for: "tv", by: "trending")
                async let t_rMovies = dataFetcher.fetchTitles(for: "movie", by: "top_rated")
                async let  t_rTV = dataFetcher.fetchTitles(for: "tv", by: "top_rated")
                
                trendingMovies=try await trMovies
                trendingTV=try await trTV
                topRatedMovies=try await t_rMovies
                topRatedTV=try await t_rTV
                
                if let title = trendingMovies.randomElement(){
                    heroTitle = title
                }
                
                
                homeStatus = .success
            } catch {
                print(error)
                homeStatus = .failed(underlyingError: error)
            }
        } else {
            homeStatus = .success
        }
    }
    
    func getVideoId(for title: String) async{
        videoIdStatus = .fetching
        
        do{
            videoId = try await dataFetcher.fetchVideoId(for: title)
            videoIdStatus = .success
        } catch {
            print(error)
            videoIdStatus = .failed(underlyingError: error)
        }
    }
    
    func getUpcomingMovies() async{
        upcomingStatus = .fetching
        
        do{
            upcomingMovies = try await dataFetcher.fetchTitles(for: "movie", by: "upcoming")
            upcomingStatus = .success
        } catch {
            print(error)
            upcomingStatus = .failed(underlyingError: error)
        }
    }
    
}
