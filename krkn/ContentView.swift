import SwiftUI

struct ContentView: View {
    enum AuthTab: String, CaseIterable {
        case login = "Вход"
        case register = "Регистрация"
    }

    @State private var selectedTab: AuthTab = .login
    @State private var login: String = ""
    @State private var password: String = ""
    @State private var captchaInput: String = ""
    @State private var captchaCode: String = ContentView.generateCaptcha()
    @State private var statusMessage: String?

    var body: some View {
        ZStack {
            Color(white: 0.96)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 22) {
                    // Логотип и заголовок KRAKEN
                    VStack(spacing: 6) {
                        Image(systemName: "mountain.2.fill")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.black)

                        Text("KRAKEN")
                            .font(.system(size: 16, weight: .black))
                            .tracking(0.8)
                            .foregroundColor(.black)
                    }
                    .padding(.top, 8)

                    // Вкладки «Вход» / «Регистрация»
                    HStack(spacing: 0) {
                        ForEach(AuthTab.allCases, id: \.self) { tab in
                            Button {
                                selectedTab = tab
                                statusMessage = nil
                            } label: {
                                VStack(spacing: 10) {
                                    Text(tab.rawValue)
                                        .font(.system(size: 15, weight: selectedTab == tab ? .semibold : .regular))
                                        .foregroundColor(selectedTab == tab ? .black : Color(white: 0.55))

                                    Rectangle()
                                        .fill(selectedTab == tab ? Color.black : Color.clear)
                                        .frame(height: 2)
                                }
                                .frame(maxWidth: .infinity)
                            }
                        }
                    }
                    .overlay(
                        Rectangle()
                            .fill(Color(white: 0.9))
                            .frame(height: 1),
                        alignment: .bottom
                    )

                    // Рабочие поля ввода
                    VStack(spacing: 14) {
                        TextField("Логин", text: $login)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .padding(.horizontal, 14)
                            .frame(height: 50)
                            .background(Color.white)
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color(white: 0.88), lineWidth: 1)
                            )

                        SecureField("Пароль", text: $password)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .padding(.horizontal, 14)
                            .frame(height: 50)
                            .background(Color.white)
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color(white: 0.88), lineWidth: 1)
                            )

                        // Блок капчи (нажатие обновляет код)
                        Button {
                            captchaCode = Self.generateCaptcha()
                            captchaInput = ""
                            statusMessage = nil} label: {
                            CaptchaView(code: captchaCode)
                                .frame(height: 125)
                                .frame(maxWidth: .infinity)
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }

                        TextField("Введите капчу", text: $captchaInput)
                            .textInputAutocapitalization(.characters)
                            .autocorrectionDisabled()
                            .padding(.horizontal, 14)
                            .frame(height: 50)
                            .background(Color.white)
                            .cornerRadius(8)
                            .overlay(
                                RoundedRectangle(cornerRadius: 8)
                                    .stroke(Color(white: 0.88), lineWidth: 1)
                            )
                    }

                    if let statusMessage {
                        Text(statusMessage)
                            .font(.system(size: 13))
                            .foregroundColor(Color(white: 0.35))
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }

                    // Кнопка действия
                    Button {
                        handleSubmit()
                    } label: {
                        Text(selectedTab == .login ? "Войти" : "Зарегистрироваться")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 52)
                            .background(Color(white: 0.08))
                            .cornerRadius(8)
                    }
                    .padding(.top, 2)
                }
                .padding(20)
                .background(Color.white)
                .cornerRadius(14)
                .shadow(color: Color.black.opacity(0.06), radius: 12, x: 0, y: 4)
                .padding(.horizontal, 14)
                .padding(.vertical, 24)
            }
        }
    }

    private func handleSubmit() {
        let trimmedLogin = login.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedCaptcha = captchaInput.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()

        guard !trimmedLogin.isEmpty, !password.isEmpty else {
            statusMessage = "Заполните логин и пароль."
            return
        }

        guard trimmedCaptcha == captchaCode else {
            statusMessage = "Капча не совпадает. Код обновлён."
            captchaCode = Self.generateCaptcha()
            captchaInput = ""
            return
        }

        statusMessage = selectedTab == .login
            ? "Форма входа проверена (локально)."
            : "Форма регистрации проверена (локально)."
    }

    private static func generateCaptcha(length: Int = 6) -> String {
        let chars = Array("ABCDEFGHJKLMNPQRSTUVWXYZ23456789")
        return String((0..<length).map { _ in chars.randomElement()! })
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

            // Декоративные лучи и линии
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

            // Символы капчи с лёгким наклоном и разным размером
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