import Foundation

/// Seleção corrente da listagem, observada pela lista e escrita pelo detalhe.
///
/// Mantido como class: a instância é compartilhada entre o filtro da lista e o
/// detalhe, e cópia por valor duplicaria o estado de seleção.
@Observable
final class TalkSelection {

    /// Talk aberta por último. O detalhe escreve, a lista lê para destacar a linha.
    var lastOpenedID: Talk.ID?
}
