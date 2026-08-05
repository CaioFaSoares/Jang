/// Destinos que saem da lista.
///
/// A View **não escolhe destino** (`docs/arquitetura.md` §3): ela renderiza a
/// rota que o ViewModel publicou. Nada de destino concreto hardcoded na tela.
enum TalkListRoute: Hashable {
    case detail(Talk)
}
