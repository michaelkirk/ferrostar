import SwiftUI

extension View {
    /// Liquid glass in `shape` where the system has it; otherwise `background` with a shadow.
    @ViewBuilder
    func navigationSurface(
        _ background: Color,
        in shape: some Shape,
        shadowRadius: CGFloat,
        isInteractive: Bool = false
    ) -> some View {
        if #available(iOS 26.0, *) {
            glassEffect(isInteractive ? .regular.interactive() : .regular, in: shape)
        } else {
            self.background(background)
                .clipShape(shape)
                .shadow(radius: shadowRadius)
        }
    }
}
