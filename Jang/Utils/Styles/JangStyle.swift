import SwiftUI

/// Cor e fonte da UI num só lugar.
///
/// **Zero hex literal** (`docs/arquitetura.md` §4): tudo semântico do sistema,
/// que já responde a Dark Mode e Dynamic Type sem asset nenhum.
///
/// ponytail: sem Asset Catalog enquanto a paleta é a do sistema. Ele entra no dia
/// em que aparecer uma cor de marca.
enum JangStyle {

    // MARK: - Cor

    static let title = Color.primary
    static let subtitle = Color.secondary
    static let featured = Color.accentColor

    // MARK: - Fonte

    static let rowTitle = Font.headline
    static let rowSubtitle = Font.subheadline
    static let rowMeta = Font.caption
    static let detailBody = Font.body
}
