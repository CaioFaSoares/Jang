import Foundation

/// Rótulos prontos para a UI.
///
/// A View não formata dado (`docs/arquitetura.md` §3): a formatação mora aqui e
/// a tela só lê.
///
/// ponytail: extension em vez de um `TalkRow` de apresentação — o struct espelho
/// custaria oito campos duplicados para ganhar nada. Vira `TalkRow` no dia em que
/// a lista precisar de campo que não existe no domínio.
extension Talk {

    /// Horário de início no fuso do dispositivo, sem data. Ex.: `09:00`.
    var timeLabel: String {
        startsAt.formatted(date: .omitted, time: .shortened)
    }
}
