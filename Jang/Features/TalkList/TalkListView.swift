import SwiftUI

/// Lista de talks.
///
/// View **passiva** (`docs/arquitetura.md` §3): lê estado do ViewModel e delega
/// ação. Sem regra de negócio, sem rede, sem formatação de dado.
struct TalkListView: View {

    @State private var viewModel: TalkListViewModel
    @State private var selection = TalkSelection()

    init(viewModel: TalkListViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle(Text("talkList.title"))
                .overlay {
                    if viewModel.source.isLoading {
                        ProgressView()
                    }
                }
        }
        .task { await viewModel.load() }
    }

    // MARK: - Estado

    @ViewBuilder
    private var content: some View {
        switch viewModel.source.state {
        case .idle, .loading:
            ProgressView()

        case .success(let talks):
            if talks.isEmpty {
                Text("Nenhuma talk encontrada")
                    .font(JangStyle.rowSubtitle)
                    .foregroundStyle(JangStyle.subtitle)
            } else {
                List(talks) { talk in
                    NavigationLink(destination: TalkDetailView(talk: talk, selection: selection)) {
                        row(for: talk)
                    }
                }
            }

        case .failure:
            ContentUnavailableView {
                Text("talkList.error.title")
            } description: {
                Text("talkList.error.message")
            } actions: {
                Button("talkList.error.retry") {
                    Task { await viewModel.load() }
                }
            }
        }
    }

    // MARK: - Linha

    private func row(for talk: Talk) -> some View {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"

        return VStack(alignment: .leading, spacing: 4) {
            Text(talk.title)
                .font(JangStyle.rowTitle)
                .foregroundStyle(selection.lastOpenedID == talk.id ? JangStyle.featured : JangStyle.title)

            Text(talk.speaker)
                .font(JangStyle.rowSubtitle)
                .foregroundStyle(JangStyle.subtitle)

            HStack(spacing: 8) {
                Text(formatter.string(from: talk.startsAt))
                Text(talk.room)

                if talk.isFeatured {
                    Text("talkList.badge.featured")
                        .foregroundStyle(Color(red: 0.98, green: 0.55, blue: 0.13))
                }
            }
            .font(JangStyle.rowMeta)
            .foregroundStyle(JangStyle.subtitle)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
