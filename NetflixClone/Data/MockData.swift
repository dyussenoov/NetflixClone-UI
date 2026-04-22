//
//  MockData.swift
//  NetflixClone
//
//  Created by Данияр Дюсенов on 16.04.2026.
//
import Foundation

struct MockData {
    
    static let featuredMovie = Movie(
        title: "Dark Horizon",
        imageName: "movie1",
        year: "2025",
        duration: "2h 08m",
        match: 98,
        description: "A former pilot uncovers a hidden conspiracy while humanity struggles to survive beyond Earth.",
        categories: ["Sci-Fi", "Thriller", "Drama"]
    )
    
    static let trendingMovies: [Movie] = [
        Movie(
            title: "Dark Horizon",
            imageName: "movie1",
            year: "2025",
            duration: "2h 08m",
            match: 98,
            description: "A former pilot uncovers a hidden conspiracy while humanity struggles to survive beyond Earth.",
            categories: ["Sci-Fi", "Thriller", "Drama"]
        ),
        Movie(
            title: "Red Night",
            imageName: "movie2",
            year: "2024",
            duration: "1h 52m",
            match: 94,
            description: "A detective races through a violent city to stop a deadly underground network.",
            categories: ["Crime", "Action"]
        ),
        Movie(
            title: "Silent Echo",
            imageName: "movie3",
            year: "2023",
            duration: "2h 01m",
            match: 91,
            description: "A grieving musician receives mysterious recordings that change everything.",
            categories: ["Mystery", "Drama"]
        ),
        Movie(
            title: "Last Signal",
            imageName: "movie4",
            year: "2025",
            duration: "1h 45m",
            match: 96,
            description: "A remote station receives one final message before communication with Earth goes dark.",
            categories: ["Sci-Fi", "Suspense"]
        ),
        Movie(
            title: "Shadow Game",
            imageName: "movie5",
            year: "2024",
            duration: "2h 11m",
            match: 89,
            description: "A brilliant strategist is trapped inside an international game of deception.",
            categories: ["Thriller", "Drama"]
        )
    ]
    
    static let popularMovies: [Movie] = [
        Movie(
            title: "Neon Run",
            imageName: "movie6",
            year: "2024",
            duration: "1h 49m",
            match: 93,
            description: "In a futuristic city, one courier carries the secret that could destroy an empire.",
            categories: ["Action", "Sci-Fi"]
        ),
        Movie(
            title: "Broken Code",
            imageName: "movie7",
            year: "2023",
            duration: "2h 06m",
            match: 90,
            description: "A gifted hacker uncovers a system designed to control more than data.",
            categories: ["Tech", "Thriller"]
        ),
        Movie(
            title: "Blue Ashes",
            imageName: "movie8",
            year: "2025",
            duration: "1h 58m",
            match: 97,
            description: "After a devastating wildfire, a family discovers the past was never truly buried.",
            categories: ["Drama", "Mystery"]
        ),
        Movie(
            title: "Deep Winter",
            imageName: "movie9",
            year: "2022",
            duration: "2h 14m",
            match: 88,
            description: "A survival team faces impossible choices in a frozen wasteland.",
            categories: ["Adventure", "Drama"]
        )
    ]
    
    static let continueWatching: [Movie] = [
        Movie(
            title: "Midnight Route",
            imageName: "movie10",
            year: "2024",
            duration: "1h 42m",
            match: 87,
            description: "A long-distance driver finds herself caught in a dangerous chase across the country.",
            categories: ["Action", "Thriller"]
        ),
        Movie(
            title: "Glass Room",
            imageName: "movie11",
            year: "2023",
            duration: "1h 55m",
            match: 92,
            description: "Inside a smart home, every device is watching.",
            categories: ["Suspense", "Tech"]
        ),
        Movie(
            title: "Fallen City",
            imageName: "movie12",
            year: "2025",
            duration: "2h 03m",
            match: 95,
            description: "A journalist enters a city erased from every official map.",
            categories: ["Mystery", "Drama"]
        )
    ]
}
