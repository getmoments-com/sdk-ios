import SwiftUI
import GetMoments

struct DemoScreen: View {

    @ObservedObject var log: DemoLog

    @State private var appId = DemoConfig.appId
    @State private var eventId = ""
    @State private var externalUserId = "external-user-1"
    @State private var token = ""
    @State private var firstName = "External"
    @State private var lastName = "User"
    @State private var email = "external.user@example.com"
    @State private var deeplink = "https://open.dev.getmoments.com/event/"
    @State private var colorScheme: ColorScheme?
    @State private var isSdkPresented = false

    var body: some View {
        NavigationStack {
            Form {
                status

                appIdSection
                openSection
                ssoSection
                appearanceSection
                deeplinkSection
                logSection
            }
            .navigationTitle("GM SDK Demo")
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .scrollDismissesKeyboard(.interactively)
            .onChange(of: colorScheme, perform: handleColorSchemeChange)
            .fullScreenCover(isPresented: $isSdkPresented) {
                GMView(eventId: eventId.isEmpty ? nil : eventId)
            }
        }
    }
}

// MARK: Components
private extension DemoScreen {

    var status: some View {
        Section {
            Text("SDK initialized · app id \(appId)")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }

    var appIdSection: some View {
        Group {
            Section("App id") {
                TextField("App id", text: $appId)
            }
            Button(
                action: handleAppIdUpdate,
                label: { Text("Update app id") },
            )
            .buttonStyle(.demo)
            .disabled(appId.isEmpty)
            .plainFormRow()
        }
    }

    var openSection: some View {
        Group {
            Section {
                TextField("Event id", text: $eventId)
            } header: {
                Text("Open")
            } footer: {
                Text("Event id (optional, opens that event instead of the home screen)")
            }
            Button(
                action: handleStandardLogin,
                label: { Text("Open SDK (standard login)") },
            )
            .buttonStyle(.demo)
            .plainFormRow()
        }
    }

    var ssoSection: some View {
        Group {
            Section {
                TextField("UserId", text: $externalUserId)
                TextField("Token (optional)", text: $token)
                TextField("First name (optional)", text: $firstName)
                TextField("Last name (optional)", text: $lastName)
                TextField("Email (optional)", text: $email)
            } header: {
                Text("Open as external user (SSO)")
            } footer: {
                Text(
                    "UserId from your backend; the SDK skips its login screens. Switching back to "
                        + "the SDK's own login needs a logout inside it: AuthService ignores an "
                        + "update that turns autoLogin off."
                )
            }
            Button(
                action: handleExternalLogin,
                label: { Text("Open SDK as this user") },
            )
            .buttonStyle(.demo)
            .disabled(externalUserId.isEmpty)
            .plainFormRow()
        }
    }

    var appearanceSection: some View {
        Section {
            Picker("Theme", selection: $colorScheme) {
                Text("System").tag(ColorScheme?.none)
                Text("Light").tag(ColorScheme?.some(.light))
                Text("Dark").tag(ColorScheme?.some(.dark))
            }
            .pickerStyle(.segmented)
            .plainFormRow()
        } header: {
            Text("Appearance")
        } footer: {
            Text("The SDK picks the theme up the next time it opens.")
        }
    }

    var deeplinkSection: some View {
        Group {
            Section {
                TextField("Url", text: $deeplink)
            } header: {
                Text("Deep link")
            } footer: {
                Text("Links the OS hands to the app are forwarded automatically.")
            }
            Button(
                action: handleDeeplink,
                label: { Text("Handle deep link") },
            )
            .buttonStyle(.demo)
            .disabled(deeplink.isEmpty)
            .plainFormRow()
        }
    }

    @ViewBuilder
    var logSection: some View {
        if !log.lines.isEmpty {
            Section("Log") {
                ForEach(log.lines, id: \.self) { line in
                    Text(line)
                        .font(.caption.monospaced())
                }
            }
        }
    }
}

// MARK: Event handlers
private extension DemoScreen {

    var externalUser: DemoUser? {
        guard !externalUserId.isEmpty else { return nil }
        return DemoUser(
            userId: externalUserId,
            autoLogin: true,
            token: token.nilIfEmpty,
            firstName: firstName.nilIfEmpty,
            lastName: lastName.nilIfEmpty,
            email: email.nilIfEmpty,
        )
    }

    func handleAppIdUpdate() {
        log.record("update(appId: \(appId))") { SdkLauncher.update(appId: appId) }
    }

    func handleStandardLogin() {
        log.record("open (standard login)") { isSdkPresented = true }
    }

    func handleExternalLogin() {
        log.record("open (SSO user \(externalUserId))") {
            SdkLauncher.update(user: externalUser)
            isSdkPresented = true
        }
    }

    func handleColorSchemeChange(_ mode: ColorScheme?) {
        log.record("update(colorScheme: \(mode.map(String.init(describing:)) ?? "system"))") {
            SdkLauncher.update(colorScheme: mode)
        }
    }

    func handleDeeplink() {
        log.record("handleDeeplink(\(deeplink))") {
            guard let url = URL(string: deeplink) else { return "invalid url" }
            return SdkLauncher.handleDeeplink(url) ? "handled" : "not a GetMoments url"
        }
    }
}

private extension View {

    func plainFormRow() -> some View {
        listRowInsets(EdgeInsets())
            .listRowBackground(Color.clear)
            .listRowSeparator(.hidden)
    }
}

private extension String {

    var nilIfEmpty: String? { isEmpty ? nil : self }
}

#Preview {
    DemoScreen(log: DemoLog())
}
