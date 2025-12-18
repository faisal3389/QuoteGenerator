import SwiftUI

struct ContentView: View {
    // MARK: - State
    // @State tells SwiftUI to watch this variable for changes
    @State private var currentQuote = "Tap the button to get inspired!"
    @State private var currentAuthor = ""
    
    // MARK: - Data
    // Array of Quote objects
    let quotes = [
        Quote(text: "The only way to do great work is to love what you do.", author: "Steve Jobs"),
        Quote(text: "Innovation distinguishes between a leader and a follower.", author: "Steve Jobs"),
        Quote(text: "Stay hungry, stay foolish.", author: "Steve Jobs"),
        Quote(text: "Life is what happens when you're busy making other plans.", author: "John Lennon"),
        Quote(text: "The future belongs to those who believe in the beauty of their dreams.", author: "Eleanor Roosevelt"),
        Quote(text: "It is during our darkest moments that we must focus to see the light.", author: "Aristotle"),
        Quote(text: "The only impossible journey is the one you never begin.", author: "Tony Robbins"),
        Quote(text: "Success is not final, failure is not fatal: it is the courage to continue that counts.", author: "Winston Churchill"),
        Quote(text: "Believe you can and you're halfway there.", author: "Theodore Roosevelt"),
        Quote(text: "The best time to plant a tree was 20 years ago. The second best time is now.", author: "Chinese Proverb"),
        Quote(text: "Your time is limited, don't waste it living someone else's life.", author: "Steve Jobs"),
        Quote(text: "Whether you think you can or you think you can't, you're right.", author: "Henry Ford"),
        Quote(text: "The only limit to our realization of tomorrow is our doubts of today.", author: "Franklin D. Roosevelt"),
        Quote(text: "Do what you can, with what you have, where you are.", author: "Theodore Roosevelt"),
        Quote(text: "Everything you've ever wanted is on the other side of fear.", author: "George Addair")
    ]
    
    // MARK: - Body (UI)
    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                colors: [.purple, .blue],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 30) {
                // Title
                Text("Quote Generator")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundColor(.white)
                    .padding(.top, 50)
                
                Spacer()
                
                // Quote Card
                VStack(spacing: 20) {
                    // Quote icon
                    Image(systemName: "quote.opening")
                        .font(.system(size: 40))
                        .foregroundColor(.purple.opacity(0.3))
                    
                    // Quote text
                    Text(currentQuote)
                        .font(.system(size: 24, weight: .medium, design: .rounded))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.primary)
                        .padding(.horizontal, 20)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    // Author
                    if !currentAuthor.isEmpty {
                        Text("— \(currentAuthor)")
                            .font(.system(size: 18, weight: .regular, design: .rounded))
                            .foregroundColor(.secondary)
                            .italic()
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(30)
                .background(
                    RoundedRectangle(cornerRadius: 25)
                        .fill(.ultraThinMaterial)
                        .shadow(color: .black.opacity(0.2), radius: 20, x: 0, y: 10)
                )
                .padding(.horizontal, 20)
                
                Spacer()
                
                // Button
                Button(action: getRandomQuote) {
                    HStack {
                        Image(systemName: "sparkles")
                        Text("New Quote")
                            .fontWeight(.semibold)
                        Image(systemName: "sparkles")
                    }
                    .font(.system(size: 20))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(
                        LinearGradient(
                            colors: [.pink, .orange],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .cornerRadius(15)
                    .shadow(color: .pink.opacity(0.5), radius: 10, x: 0, y: 5)
                }
                .padding(.horizontal, 40)
                .padding(.bottom, 50)
            }
        }
    }
    
    // MARK: - Methods
    // This function runs when the button is tapped
    func getRandomQuote() {
        // Get a random quote from the array
        if let randomQuote = quotes.randomElement() {
            // Update state - SwiftUI will automatically refresh the UI
            currentQuote = randomQuote.text
            currentAuthor = randomQuote.author
        }
    }
}

// MARK: - Quote Model
// This struct defines what a Quote looks like
struct Quote {
    let text: String
    let author: String
}

// MARK: - Preview
#Preview {
    ContentView()
}
