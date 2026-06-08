import SwiftUI

func randomIcon() -> String {
    let icons = [
        "star.fill", "heart.fill", "bolt.fill",
        "flame.fill", "leaf.fill", "snow",
        "sun.max.fill", "moon.stars.fill",
        "camera.fill", "music.note", "gamecontroller.fill",
        "car.fill", "airplane", "bicycle", "square.and.pencil.circle.fill",
        "lasso.badge.sparkles", "studentdesk", "paperclip.badge.ellipsis",
        "sun.min", "moon.dust", "app.badge.clock"
    ]
    return icons.randomElement() ?? "star.fill"
}
