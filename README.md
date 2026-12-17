# Avaliação 3: Sistema de Chamados

Projeto em trio, nível iniciante. Cada pessoa é responsável por uma tela, e a nota é individual.

| Aluno | Parte | Branch |
|---|---|---|
| Fábio | A: lista | `feature_fabio` |
| Felipe | B: formulário | `feature_felipe` |
| Marcos | C: detalhe | `feature_marcos` |

## Como executar

Terminal 1 (API):

    npm run setup   # só na primeira vez
    npm start

Terminal 2 (app):

    flutter pub get
    flutter run

Celular Android via USB:

    adb reverse tcp:3000 tcp:3000
    flutter run --dart-define=API_URL=http://localhost:3000

## Modelos (já vêm prontos)

Os modelos já estão em `lib/models/`, com `fromMap` e, onde há envio, `toMap`.
O `id` não é enviado no POST. Não é preciso alterá-los.

| Modelo | Campos |
|---|---|
| Tecnico | id, nome |
| Chamado | id, titulo, descricao, status, tecnicoId, criadoEm (+ `tecnico`, quando a requisição usa `_expand=tecnico`) |
| Comentario | id, chamadoId, texto, criadoEm |

`status`: `aberto`, `em_andamento` ou `resolvido`. Para mostrar na tela, use `Chamado.statusLegivel(status)`.

## Partes individuais

Cada pessoa mexe só na própria tela e no próprio serviço.

### Pessoa A (Fábio): lista (`chamados_page.dart`, `lista_service.dart`)

Implementar, na ordem dos números (procure por `TODO (A`):

1. `GET /chamados?_expand=tecnico`
2. `FutureBuilder` com carregando, erro e lista vazia.
3. Mostrar título, status e **nome** do técnico.
4. Filtrar por status com query parameter.
5. Botão de atualizar; tocar no item abre o detalhe; botão de editar em cada item.
6. Remover os itens temporários.

### Pessoa B (Felipe): formulário (`chamado_form_page.dart`, `form_service.dart`)

Já vem pronto: campos, `Form`, `GlobalKey`, controllers e botão Salvar.

Implementar, na ordem dos números (procure por `TODO (B`):

1. Regras dos `validator` e bloqueio do envio: título e descrição obrigatórios, técnico selecionado.
2. `GET /tecnicos` para o campo de seleção.
3. `GET /chamados/{id}` para preencher a edição.
4. `POST /chamados` para criar e `PUT /chamados/{id}` para editar. O PUT preserva `criadoEm`.
5. `SnackBar` de sucesso ou erro.

Explicar: para que serve o `GlobalKey` e o que acontece no `validate()`.

### Pessoa C (Marcos): detalhe (`chamado_detalhe_page.dart`, `detalhe_service.dart`)

Já vem pronto: layout do detalhe, lista e campo de comentário.

Implementar, na ordem dos números (procure por `TODO (C`):

1. `GET /chamados/{id}?_expand=tecnico`, mostrando o **nome** do técnico.
2. `GET /chamados/{id}/comentarios`
3. `POST /comentarios` (não aceitar texto vazio).
4. `DELETE /comentarios/{id}` com diálogo de confirmação.
5. Estados de carregando, erro e sem comentários.

Explicar: como a tela se atualiza depois de criar ou excluir um comentário.

Extra (sem nota): mudar o status com `PATCH /chamados/{id}`.

## Git

O projeto base, com os modelos, já está na `main`. Cada pessoa já tem a própria branch, criada a partir dela,
com o **próprio nome** (veja a tabela no início), e faz nela todos os TODOs da **sua parte**:

    git clone https://github.com/w3soft-fabio/avaliacao_3.git
    cd avaliacao_3
    git checkout feature_fabio        # Felipe: feature_felipe   Marcos: feature_marcos

Se já tiver clonado antes, rode `git fetch` antes do `git checkout`.

Faça commits ao longo do trabalho, de preferência um por TODO (ex.: `git commit -m "A2: FutureBuilder"`).

Depois: PR da sua branch para a `main`, revisão por um colega e merge.

**Atenção:** a API grava no `server/db.json` toda vez que o app cria, edita ou exclui algo.
Não façam commit dessas mudanças, senão os PRs vão ter conflito. Antes de cada commit:

    git restore server/db.json

## Depois dos três merges: teste juntos na `main`

1. Criar um chamado; ele aparece na lista ao voltar.
2. Editar o chamado; a lista mostra a mudança.
3. Abrir o detalhe, comentar e excluir o comentário.
4. Filtrar por status.
5. Desligar a API; as telas mostram erro, sem travar.

## Regras

- HTTP com o pacote **Dio**.
- Uma branch e um PR por pessoa. Outra pessoa revisa antes do merge.
- Pode consultar documentação. Cada um precisa saber explicar o que entregou.

## Avaliação individual (10 pontos)

| Critério | Pontos |
|---|---|
| Sua parte funciona, inclusive com o servidor desligado (mostra erro) | 4 |
| Explica o próprio código | 3 |
| Faz uma pequena mudança na parte de um colega | 2 |
| Revisa o PR de um colega com um comentário útil | 1 |
