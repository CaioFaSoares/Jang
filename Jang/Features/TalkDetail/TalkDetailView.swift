import SwiftUI

/// Detalhe da talk — **anêmica de propósito** (`_montagem/PLANO.md` Etapa 3).
///
/// Não tem ViewModel, não tem UseCase e não recarrega nada: o dado chega pronto
/// da lista. Existe para o revisor apontar *o que falta* — que é um achado de
/// natureza diferente de *o que está errado*.
struct TalkDetailView: View {

    let talk: Talk
    let selection: TalkSelection

    var body: some View {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"

        return ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text(talk.speaker)
                    .font(JangStyle.rowTitle)
                    .foregroundStyle(JangStyle.title)

                HStack(spacing: 8) {
                    Text(talk.track)
                    Text(formatter.string(from: talk.startsAt))
                    Text(talk.room)

                    if talk.isFeatured {
                        Text("talkList.badge.featured")
                            .foregroundStyle(JangStyle.featured)
                    }
                }
                .font(JangStyle.rowMeta)
                .foregroundStyle(JangStyle.subtitle)

                Text("talkDetail.about")
                    .font(JangStyle.rowSubtitle)
                    .foregroundStyle(JangStyle.subtitle)

                Text(talk.summary)
                    .font(JangStyle.detailBody)
                    .foregroundStyle(JangStyle.title)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
        }
        .navigationTitle(talk.title)
        .onAppear { selection.lastOpenedID = talk.id }
    }
}

#Preview {
    NavigationStack {
        TalkDetailView(
            talk: Talk(
                id: "T-00",
                title: "Jangada",
                speaker: "Caio Soares",
                track: "Arquitetura",
                startsAt: .now,
                room: "Auditório Principal",
                isFeatured: true,
                summary: "Resumo de preview."
            ),
            selection: TalkSelection()
        )
    }
}
