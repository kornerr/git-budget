import SwiftCrossUI
import WinUI
import WinUIBackend

public enum CUIButtonStyle {
    case borderedProminent
}

public extension SwiftCrossUI.Button {
    func buttonStyle(_ style: CUIButtonStyle) -> some View {
        return inspect(.onCreate) { button in
            switch style {
            case .borderedProminent:
                button.style = Application.current.resources.lookup("AccentButtonStyle") as? Style
            }
        }
    }
}
