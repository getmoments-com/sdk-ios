import SwiftUI

private let buttonHeight: CGFloat = 44
private let cornerRadius: CGFloat = 10

struct DemoButtonStyle: ButtonStyle {

    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: buttonHeight)
            .background(Color.accentColor.opacity(isEnabled ? 1 : 0.4))
            .clipShape(.rect(cornerRadius: cornerRadius))
            .opacity(configuration.isPressed ? 0.8 : 1)
    }
}

extension ButtonStyle where Self == DemoButtonStyle {

    static var demo: DemoButtonStyle { DemoButtonStyle() }
}

#Preview {
    Form {
        Section("Fields") {
            TextField("Event id", text: .constant(""))
        }

        Button(
            action: {},
            label: { Text("Open SDK") },
        )
        .buttonStyle(.demo)

        Button(
            action: {},
            label: { Text("Disabled") },
        )
        .buttonStyle(.demo)
        .disabled(true)
    }
}
