//
//  HomeView.swift
//  NetflixClone
//
//  Created by Данияр Дюсенов on 16.04.2026.
//
import SwiftUI

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        topBar
                        
                        HeroBannerView(movie: MockData.featuredMovie)
                        
                        VStack(spacing: 28) {
                            MovieRowView(title: "Trending Now", movies: MockData.trendingMovies)
                            MovieRowView(title: "Popular on Netflix", movies: MockData.popularMovies)
                            MovieRowView(title: "Continue Watching", movies: MockData.continueWatching)
                        }
                        .padding(.bottom, 30)
                    }
                }
            }
            .navigationBarHidden(true)
            .navigationDestination(for: Movie.self) { movie in
                MovieDetailView(movie: movie)
            }
        }
    }
    
    private var topBar: some View {
        HStack {
            Text("NETFLIX")
                .font(.system(size: 28, weight: .heavy))
                .foregroundColor(.red)
            
            Spacer()
            
            HStack(spacing: 18) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.white)
                    .font(.title3)
                
                NavigationLink {
                    AccountView()
                } label: {
                    Image(systemName: "person.crop.circle")
                        .foregroundColor(.white)
                        .font(.title2)
                }
            }
        }
        .padding(.horizontal)
        .padding(.top, 12)
    }
}
