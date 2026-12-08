# language: pt
Funcionalidade: [nome da funcionalidade]

  # Cada cenário cita o REQ/RULE de origem em uma tag, ex.: @REQ-DOM-001
  Regra: [regra de negócio em linguagem do domínio]

    Cenário: [caminho feliz]
      Dado [contexto]
      Quando [ação]
      Então [resultado observável]

    Cenário: [entrada inválida / limite / falha de dependência]
      Dado [contexto]
      Quando [ação]
      Então [resultado observável]

# Categorias a considerar por regra: caminho feliz, entrada inválida, limite inferior/superior,
# estado inexistente, repetição, concorrência, falha de dependência, permissão, segurança/privacidade.
