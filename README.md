# Toolbox

Engine compartilhada para componentes e utilitários Rails. A intenção é
centralizar gradualmente as funcionalidades hoje distribuídas entre as engines.

Esta versão é desenvolvida na branch `core` de `adicione/toolbox`. A branch
`main` preserva a Toolbox antiga usada pelo Monolith; a linha do Core não é uma
atualização compatível daquela API baseada em Bootstrap.

Para disponibilizar a engine em um clone do Core:

```bash
git clone --branch core git@github.com:adicione/toolbox.git engines/toolbox
```

A primeira funcionalidade é o resumo de erros de validação para formulários,
com ViewComponent e o visual do Superstyles. Esse componente não depende de
models do aplicativo, de migrations ou de JavaScript.

No aplicativo que já utiliza Superstyles, adicione a gem local:

```ruby
gem "toolbox", path: "engines/toolbox"
```

Use o mesmo componente em qualquer formulário baseado em ActiveRecord ou
ActiveModel:

```erb
<%= form_with model: record do |form| %>
  <%= render Toolbox::ValidationFeedbackComponent.new(record: form.object) %>
  <!-- Campos do formulário -->
<% end %>
```

O componente não renderiza nada sem erros. Após uma validação malsucedida,
reapresente o formulário com o mesmo objeto e status `:unprocessable_entity`.
Ele mostra `record.errors.full_messages`, incluindo erros de atributos aninhados
propagados pelo Rails. As mensagens são escapadas normalmente pelo ERB.

O título acompanha `I18n.locale`, com traduções em inglês e português brasileiro.
O aplicativo pode sobrescrever `toolbox.validation_feedback.title` nas suas
traduções ou passar `title:`. O argumento opcional `id:` permite usar o mesmo
record em mais de um formulário simultaneamente com identificadores distintos.

```erb
<%= render Toolbox::ValidationFeedbackComponent.new(
  record: form.object, title: "Confira os dados", id: "registration_errors"
) %>
```

Funciona em HTML e em formulários reapresentados por Turbo, inclusive dentro
de modais e gavetas. A validação continua sendo responsabilidade dos models
e dos controllers já usados pelo formulário. As funcionalidades de Unimask e
Superstyles continuam nessas engines até serem transferidas para Toolbox.

O Core já fornece a importação e o build do Superstyles. Recompile o CSS após
adicionar a engine: `bin/rails tailwindcss:build`.
