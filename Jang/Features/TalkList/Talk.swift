import Foundation

/// Talk no domínio: `struct` imutável, sem nada de transporte.
///
/// Separada de `TalkDTO` **de propósito** (`docs/arquitetura.md` §3): o DTO é o
/// que chega do JSON, `Talk` é o que o app entende. Quem traduz é o Repository.
struct Talk: Identifiable, Hashable {
    let id: String
    let title: String
    let speaker: String
    let track: String
    let startsAt: Date
    let room: String
    let isFeatured: Bool
    let summary: String
}
