//
//  MovieDetailView.swift
//  NetflixClone
//
//  Created by Данияр Дюсенов on 16.04.2026.
//
import SwiftUI

struct MovieDetailView: View {
    let movie: Movie
    @State private var isInMyList = false
    
    private let columns = [
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14),
        GridItem(.flexible(), spacing: 14)
    ]
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    topPoster
                    
                    VStack(alignment: .leading, spacing: 16) {
                        Text(movie.title)
                            .font(.largeTitle)
                            .fontWeight(.heavy)
                            .foregroundColor(.white)
                        
                        HStack(spacing: 10) {
                            Text("\(movie.match)% Match")
                                .foregroundColor(.green)
                                .fontWeight(.bold)
                            
                            Text(movie.year)
                                .foregroundColor(.gray)
                            
                            Text(movie.duration)
                                .foregroundColor(.gray)
                        }
                        .font(.subheadline)
                        
                        HStack(spacing: 12) {
                            ActionButtonView(
                                title: "Play",
                                icon: "play.fill",
                                backgroundColor: .white,
                                textColor: .black
                            ) {
                            }
                            
                            ActionButtonView(
                                title: isInMyList ? "Added" : "My List",
                                icon: isInMyList ? "checkmark" : "plus",
                                backgroundColor: Color.white.opacity(0.12),
                                textColor: .white
                            ) {
                                isInMyList.toggle()
                            }
                        }
                        
                        NavigationLink {
                            TrailerPlayerView(movieTitle: movie.title)
                        } label: {
                            HStack(spacing: 10) {
                                Image(systemName: "film.fill")
                                Text("Watch Trailer")
                                    .fontWeight(.bold)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(10)
                        }
                        .buttonStyle(.plain)
                        
                        Text(movie.description)
                            .font(.body)
                            .foregroundColor(.white.opacity(0.92))
                            .lineSpacing(5)
                        
                        Text("Genres: \(movie.categories.joined(separator: ", "))")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        
                        Divider()
                            .background(Color.gray.opacity(0.35))
                        
                        Text("More Like This")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        LazyVGrid(columns: columns, spacing: 18) {
                            ForEach(MockData.popularMovies) { item in
                                NavigationLink(value: item) {
                                    VStack(alignment: .leading, spacing: 8) {
                                        ZStack(alignment: .bottomLeading) {
                                            Image(item.imageName)
                                                .resizable()
                                                .scaledToFill()
                                                .frame(height: 150)
                                                .frame(maxWidth: .infinity)
                                                .clipped()
                                                .cornerRadius(10)
                                                .overlay(
                                                    LinearGradient(
                                                        colors: [.clear, .black.opacity(0.78)],
                                                        startPoint: .center,
                                                        endPoint: .bottom
                                                    )
                                                    .cornerRadius(10)
                                                )
                                            
                                            Text(item.title)
                                                .font(.subheadline)
                                                .fontWeight(.bold)
                                                .foregroundColor(.white)
                                                .lineLimit(2)
                                                .padding(8)
                                        }
                                        
                                        Text(item.title)
                                            .font(.caption)
                                            .foregroundColor(.white)
                                            .lineLimit(1)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .padding(.horizontal, 20)
                    .padding(.bottom, 30)
                }
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    AccountView()
                } label: {
                    Image(systemName: "person.crop.circle")
                        .foregroundColor(.white)
                }
            }
        }
        .navigationDestination(for: Movie.self) { selectedMovie in
            MovieDetailView(movie: selectedMovie)
        }
    }
    
    private var topPoster: some View {
        ZStack(alignment: .bottomLeading) {
            Image(movie.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 400)
                .frame(maxWidth: .infinity)
                .clipped()
            
            LinearGradient(
                colors: [.black.opacity(0.35), .clear],
                startPoint: .top,
                endPoint: .center
            )
            .frame(height: 400)
            
            LinearGradient(
                colors: [.clear, .black.opacity(0.92)],
                startPoint: .center,
                endPoint: .bottom
            )
            .frame(height: 400)
        }
    }
}
