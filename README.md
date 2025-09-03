# Finance App – Desafio Técnico iOS

## Contexto
Este projeto implementa um aplicativo de transações financeiras para iOS, focado em avaliar boas práticas, arquitetura, testes e lógica financeira básica. Desenvolvido em Swift com SwiftUI e SwiftData, atende aos requisitos do desafio original (adaptado de Flutter para iOS nativo, com aprovação do time de recrutamento).

## Funcionalidades
- Visualizar saldo e extrato (via API mock).
- Realizar transferências entre contas (simulada, com validação básica).
- Visualizar histórico de transações (persistido localmente com SwiftData).
- Não inclui autenticação/cadastro, priorizando funcionalidades principais.

## Requisitos Técnicos
- Swift 5.0+ e SwiftUI para iOS.
- Arquitetura MVVM para gerenciamento de estado (com `Combine` e `async/await`).
- Integração com API mock (JSON local estático).
- Persistência local com SwiftData (para histórico de transações).
- Testes unitários (`XCTest`) para lógica de negócio e integração.
- Boas práticas: SOLID, DRY, KISS; views reutilizáveis (ex.: `TransactionView`); tratamento de erros e loading.

## Decisões Técnicas
- **Arquitetura**: MVVM para separação clara (Models para entidades, ViewModels para estado/lógica, Views para UI).
- **Gerenciamento de Estado**: `Combine` para reatividade e `async/await` para operações assíncronas.
- **API Mock**: Dados JSON estáticos no `MockAPIService` para simular endpoints, evitando dependências externas.
- **Persistência**: SwiftData para armazenar transações localmente, permitindo acesso offline ao histórico.
- **UI**: SwiftUI para responsividade em diferentes dispositivos iOS, com previews para desenvolvimento.
- **Testes**: Cobertura unitária para serviços e ViewModels; testes de UI básicos para fluxos principais.
- **Razões para Escolhas**: Foco em simplicidade nativa do iOS, performance e manutenção, atendendo ao checklist sem complexidade excessiva.

## Como Rodar o Projeto
1. **Abra o Projeto no Xcode** (versão 16.4 ou superior):

2. **Execute o App**:
- Selecione um simulador iOS (ex.: iPhone 14) e clique em "Run" (Cmd + R).
- O app inicia com tabs para Saldo, Transferir e Histórico.

## Como Rodar os Testes
- No Xcode, selecione o scheme "FinanceTests" e execute testes unitários (Cmd + U).
- Para testes de UI, selecione "FinanceUITests" e execute.

## Critérios de Avaliação (Alinhamento com CHECKLIST.md)
- [x] Arquitetura limpa: MVVM implementado.
- [x] Gerenciamento de estado: `Combine` e `async/await`.
- [x] Testes unitários e de integração: Cobertos em `FinanceTests.swift` e `FinanceUITests.swift`.
- [x] Boas práticas de código: SOLID/DRY/KISS aplicados (ex.: serviços encapsulados).
- [x] Uso de widgets customizados: `TransactionView` reutilizável.
- [x] Integração com API: Mock com JSON local.
- [x] Persistência local: SwiftData para transações.
- [x] Tratamento de erros e loading: Estados em ViewModels com `ProgressView`.
- [x] Responsividade: SwiftUI nativo para iOS.
- [x] Documentação: Este README com decisões técnicas.

## Observações
- O projeto é básico para demonstração, sem dependências externas.
- Erros comuns: Certifique-se de que o simulador suporte SwiftData (iOS 17+).

Dúvidas? Contate o time de recrutamento.
