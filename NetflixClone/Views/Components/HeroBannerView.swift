//
//  HeroBannerView.swift
//  NetflixClone
//
//  Created by Данияр Дюсенов on 16.04.2026.
//
import SwiftUI

struct HeroBannerView: View {
    let movie: Movie
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            Image(movie.imageName)
                .resizable()
                .scaledToFill()
                .frame(height: 430)
                .frame(maxWidth: .infinity)
                .clipped()
            
            LinearGradient(
                colors: [.clear, .black.opacity(0.9)],
                startPoint: .center,
                endPoint: .bottom
            )
            .frame(height: 430)
            
            LinearGradient(
                colors: [.black.opacity(0.35), .clear],
                startPoint: .top,
                endPoint: .center
            )
            .frame(height: 430)
            
            VStack(alignment: .leading, spacing: 14) {
                Spacer()
                
                Text(movie.title)
                    .font(.system(size: 34, weight: .heavy))
                    .foregroundColor(.white)
                
                Text(movie.categories.joined(separator: " • "))
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.9))
                
                HStack(spacing: 12) {
                    Button {
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: "plus")
                            Text("My List")
                                .font(.caption)
                        }
                        .foregroundColor(.white)
                    }
                    
                    Spacer()
                    
                    Button {
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "play.fill")
                            Text("Play")
                                .fontWeight(.bold)
                        }
                        .foregroundColor(.black)
                        .padding(.horizontal, 26)
                        .padding(.vertical, 10)
                        .background(Color.white)
                        .cornerRadius(6)
                    }
                    
                    Spacer()
                    
                    Button {
                    } label: {
                        VStack(spacing: 4) {
                            Image(systemName: "info.circle")
                            Text("Info")
                                .font(.caption)
                        }
                        .foregroundColor(.white)
                    }
                }
            }
            .padding(.horizontal, 30)
            .padding(.bottom, 24)
        }
    }
}
