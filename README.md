# AJA Digital Full

O AJA Digital reúne materiais de aula, atividades, avisos e fóruns em um só lugar. O ambiente de demonstração já vem com turmas, conteúdos e entregas fictícias para explorar como estudante, professora ou administradora.

## Como executar

Com o Git instalado e o Docker Desktop aberto, rode no terminal:

~~~sh
git clone --recurse-submodules https://github.com/joao-0213/aja-digital-full.git
cd aja-digital-full
docker compose up --build --wait
~~~

Na primeira execução, o Docker prepara o ambiente e carrega os dados de demonstração. Quando o comando terminar, abra a [página de login](http://127.0.0.1:3000/login). Use o endereço com `127.0.0.1` para que o navegador mantenha a sessão.

## Contas de demonstração

Escolha uma conta, preencha **E-mail** e **Senha** e clique em **Entrar**. As contas abaixo já estão prontas para uso no ambiente local.

| Perfil | Nome | E-mail | Senha local |
| --- | --- | --- | --- |
| Estudante | Alex Aluno | `aluno@aja.local.test` | `AjaDemo-2026!` |
| Estudante | Beatriz Aluna | `bia@aja.local.test` | `AjaDemo-2026!` |
| Estudante | Caio Curioso | `caio@aja.local.test` | `AjaDemo-2026!` |
| Professora | Daniela Professora | `professora@aja.local.test` | `AjaDemo-2026!` |
| Administradora | Ana Administração | `admin@aja.local.test` | `AjaDemo-2026!` |

Para trocar de perfil, clique no seu nome ou avatar, escolha **Sair da conta** e entre com a próxima conta.

## Roteiro do cursinho

Pinha e Pinhão têm 12 disciplinas, de Matemática a Redação. Sapé está em formação e Grimpa guarda o histórico de uma turma encerrada.

| Conta local | O que testar |
| --- | --- |
| **`aluno@aja.local.test`** | Conta principal da demonstração. Comece pelo painel da Pinha e siga o roteiro abaixo. |
| `lia@aja.local.test` | Na Pinhão, continue o simulado de cinemática, entregue a reescrita em atraso e abra o fórum de Matemática para ver a figura e a resposta aceita. |
| `tomas@aja.local.test` | Compare o recibo da redação entregue em atraso com o portfólio de escalas que aguarda a publicação da nota. |
| `professora@aja.local.test` | Confira o PDF de Tomás e publique a devolutiva em rascunho. Em Matemática, monte outro quiz com questões do acervo. |
| `helena@aja.local.test` | Abra o plantão no calendário, corrija a reescrita e consulte a disciplina em preparação na Sapé. |
| `admin@aja.local.test` | Consulte a matrícula pendente de Dora, o histórico encerrado de Iara, a lista de espera cancelada e a professora Clara, ainda sem disciplina. |

Entre primeiro como `aluno@aja.local.test` com a senha local `AjaDemo-2026!`.

1. Abra **Matemática** no painel. Retome a leitura sobre gráficos, abra o PDF de proporções e veja o progresso em outras disciplinas.
2. Em **Atividades**, retome o **Simulado Enem: gráficos e proporções** e consulte o resultado **6,67 de 10** do diagnóstico. No **Banco de questões**, pratique a questão ilustrada do congestionamento.
3. Em **Redação**, abra o rascunho da semana para anexar um arquivo. Consulte a entrega diagnóstica em TXT com nota **880 de 1.000**. Em **Física**, veja o recibo do relatório em CSV entregue em atraso e que aguarda correção.
4. No **Fórum**, abra o gráfico JPG de cinemática com resposta aceita, o esquema WebP de Redação e a dúvida que leva direto a uma questão do Enem.
5. Em **Frequência**, confira presenças e faltas em quatro disciplinas. No **Calendário**, veja o plantão com horário, o simulado de dia inteiro e os prazos das atividades.

As contas desta tabela usam a mesma senha local das demais contas de demonstração. Em um volume existente, rode `docker compose run --rm --no-deps demo-seed` com os serviços ativos. A carga preserva as contas, senhas e tentativas anteriores e retira os três exemplos antigos do catálogo ativo.

## Como testar os e-mails

Na instalação padrão, os e-mails ficam na [caixa de teste do Mailpit](http://127.0.0.1:8025). Para ver o fluxo de confirmação, crie uma conta com um endereço fictício em [Cadastro](http://127.0.0.1:3000/cadastro), abra a mensagem no Mailpit e siga o link recebido. Você também pode testar **Esqueci minha senha** na tela de login com essa conta.

### Enviar e-mails reais com o Resend

Para entregar mensagens em uma caixa de e-mail real, verifique um domínio no painel do Resend e crie uma chave de API com permissão **Sending access**. [Verificar um domínio](https://resend.com/docs/dashboard/domains/introduction) · [Criar uma chave de API](https://resend.com/docs/dashboard/api-keys/introduction)

Se ainda não tiver um `.env`, copie o [`.env.example`](.env.example) para um arquivo chamado `.env`, ao lado do `compose.yaml`. Se o `.env` já existir, acrescente ou atualize as variáveis do modelo nele. O Docker Compose carrega esse arquivo automaticamente quando executado na raiz do projeto.

Substitua `EMAIL_PROVIDER_TOKEN` pela chave criada no Resend e `EMAIL_PROVIDER_FROM` por um endereço no domínio que você verificou. Guarde a chave no `.env`, que é ignorado pelo Git. `EMAIL_ACTION_BASE_URL` define o endereço usado nos links de confirmação e recuperação. Com `127.0.0.1`, abra esses links no mesmo computador em que o AJA Digital está rodando.

Se o ambiente já estiver rodando, aplique a configuração ao serviço de e-mail com `docker compose up --no-deps --wait email`. Depois, teste o cadastro com um endereço real ao qual você tenha acesso e confira a mensagem na sua caixa de entrada.

Para usar o Mailpit em um ambiente já iniciado, rode o comando abaixo. Ele usa a configuração de exemplo para o serviço de e-mail.

~~~sh
docker compose --env-file backend/env.integrated.example up --no-deps --wait email
~~~

Para voltar ao Resend, rode `docker compose up --no-deps --wait email` novamente.

## Parar o ambiente

Para parar o ambiente e guardar os dados para a próxima sessão, rode `docker compose down`.
