//
//  TrailerPlayerView.swift
//  NetflixClone
//
//  Created by Данияр Дюсенов on 17.04.2026.
//
import SwiftUI
import AVKit

struct TrailerPlayerView: View {
    let movieTitle: String
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if let url = Bundle.main.url(forResource: "trailer", withExtension: "mp4") {
                VideoPlayer(player: AVPlayer(url: url))
                    .ignoresSafeArea(edges: .bottom)
            } else {
                VStack(spacing: 16) {
                    Image(systemName: "video.slash")
                        .font(.system(size: 50))
                        .foregroundColor(.red)
                    
                    Text("Trailer not found")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Add a file named trailer.mp4 to your project bundle.")
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }
            }
        }
        .navigationTitle("\(movieTitle) Trailer")
        .navigationBarTitleDisplayMode(.inline)
    }
}
