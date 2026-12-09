leftSpike.addLine(to: CGPoint(x: w * 0.35, y: h * 0.27))
            leftSpike.addLine(to: CGPoint(x: w * 0.49, y: h * 0.50))
            leftSpike.addLine(to: CGPoint(x: w * 0.41, y: h * 0.94))
            leftSpike.closeSubpath()
            context.fill(leftSpike, with: .color(black))

            // Средний элемент
            var midSpike = Path()
            midSpike.move(to: CGPoint(x: w * 0.48, y: h * 0.72))
            midSpike.addLine(to: CGPoint(x: w * 0.56, y: h * 0.44))
            midSpike.addLine(to: CGPoint(x: w * 0.49, y: h * 0.29))
            midSpike.addLine(to: CGPoint(x: w * 0.54, y: h * 0.17))
            midSpike.addLine(to: CGPoint(x: w * 0.55, y: h * 0.28))
            midSpike.addLine(to: CGPoint(x: w * 0.70, y: h * 0.44))
            midSpike.addLine(to: CGPoint(x: w * 0.68, y: h * 0.72))
            midSpike.closeSubpath()
            context.fill(midSpike, with: .color(black))

            // Правый меньший элемент
            var rightSpike = Path()
            rightSpike.move(to: CGPoint(x: w * 0.72, y: h * 0.85))
            rightSpike.addLine(to: CGPoint(x: w * 0.80, y: h * 0.58))
            rightSpike.addLine(to: CGPoint(x: w * 0.74, y: h * 0.44))
            rightSpike.addLine(to: CGPoint(x: w * 0.86, y: h * 0.58))
            rightSpike.addLine(to: CGPoint(x: w * 0.94, y: h * 0.85))
            rightSpike.closeSubpath()
            context.fill(rightSpike, with: .color(black))
        }
    }
}

private struct CaptchaView: View {
    let code: String

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(white: 0.52), Color(white: 0.34)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )

            GeometryReader { geo in
                Path { path in
                    let w = geo.size.width
                    let h = geo.size.height
                    for i in stride(from: 0.0, through: w, by: 28.0) {
                        path.move(to: CGPoint(x: i, y: 0))
                        path.addLine(to: CGPoint(x: i * 0.75, y: h))
                    }
                }
                .stroke(Color.white.opacity(0.14), lineWidth: 2)
            }

            HStack(spacing: 8) {
                ForEach(Array(code.enumerated()), id: \.offset) { index, char in
                    Text(String(char))
                        .font(.system(size: index % 2 == 0 ? 28 : 24, weight: .heavy, design: .rounded))
                        .foregroundColor(index % 2 == 0 ? Color.white.opacity(0.92) : Color.black.opacity(0.65))
                        .rotationEffect(.degrees(Double((index * 13) % 25) - 12))
                        .offset(y: CGFloat((index % 3) - 1) * 5)
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
