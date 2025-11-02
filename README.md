# 📚 Projetos Solidity - Exercícios Práticos

Este repositório contém uma coleção de contratos inteligentes desenvolvidos em Solidity para aprendizado e prática de conceitos fundamentais da programação blockchain. Cada projeto explora diferentes aspectos do desenvolvimento de smart contracts na Ethereum.

## 🌟 Projetos Destaque

### 1. 💰 **Crowdfunding** - Sistema de Financiamento Coletivo
**Arquivo:** `Crowdfunding.sol`

Um contrato completo de crowdfunding que demonstra conceitos avançados de Solidity:

**Conceitos Praticados:**
- ✅ **Modifiers** - `onlyOwner` para controle de acesso
- ✅ **Events** - `NewFunding` para logs de transações
- ✅ **Mappings** - Controle de fundadores e valores
- ✅ **Arrays dinâmicos** - Lista de endereços de fundadores
- ✅ **Transferências de Ether** - Sistema de depósito e saque
- ✅ **Payable functions** - Recebimento de pagamentos

**Funcionalidades:**
- Permite que usuários financiem o projeto enviando Ether
- Apenas o proprietário pode sacar os fundos
- Reset automático de dados após saque
- Tracking completo de fundadores e valores

---

### 2. 🛒 **Marketplace** - Mercado Descentralizado
**Arquivo:** `Marketplace.sol`

Um marketplace completo para compra e venda de produtos digitais:

**Conceitos Praticados:**
- ✅ **Structs** - Estrutura `Product` com múltiplos campos
- ✅ **State management** - Controle de estado dos produtos
- ✅ **Complex logic** - Validações e cálculos de reembolso
- ✅ **Ether handling** - Sistema de pagamento com troco
- ✅ **Security patterns** - Validações de segurança

**Funcionalidades:**
- Criação de produtos com nome e preço
- Sistema de compra com validação de fundos
- Proteção contra auto-compra
- Cálculo automático de troco
- Transferência automática de propriedade

---

### 3. 🔮 **Price Oracle** - Integração Chainlink
**Arquivo:** `aggregator_interface/LastPriceOfEth.sol`

Integração com oráculos Chainlink para obter preços em tempo real:

**Conceitos Praticados:**
- ✅ **External interfaces** - `AggregatorV3Interface`
- ✅ **Oracle integration** - Conexão com Chainlink
- ✅ **Import statements** - Uso de bibliotecas externas
- ✅ **Data feeds** - Consumo de dados externos
- ✅ **Real-world applications** - Casos de uso práticos

**Funcionalidades:**
- Consulta preço ETH/USD em tempo real
- Integração com testnet Sepolia
- Normalização de dados do oracle

---

### 4. 👤 **Sistema de Dados Pessoais** - Evolução de Contratos
**Arquivos:** `PersonDataStorage.sol`, `PersonDataStorageV2.sol`, `PersonDataStorageV3.sol`

Uma progressão educativa mostrando evolução de contratos:

**V1 - Conceitos Básicos:**
- ✅ **Variable types** - string, uint, bool
- ✅ **Visibility modifiers** - public, private, internal

**V2 - Interatividade:**
- ✅ **Constructor** - Inicialização de estado
- ✅ **Getter/Setter functions** - Manipulação de dados
- ✅ **Internal functions** - Reutilização de código
- ✅ **External functions** - Interface pública

**V3 - Estruturas Avançadas:**
- ✅ **Enums** - `GradeStatus` para estados definidos
- ✅ **Structs** - `Person` como estrutura complexa
- ✅ **Conditional logic** - Lógica de aprovação/reprovação

---

### 5. 📋 **Sistema de Petições** - Gerenciamento de Arrays
**Arquivo:** `Petition.sol`

Demonstra manipulação avançada de arrays e mappings:

**Conceitos Praticados:**
- ✅ **Fixed vs Dynamic arrays** - `string[3]` vs `string[]`
- ✅ **Array bounds** - Verificação de limites
- ✅ **Mappings** - Controle de status
- ✅ **Conditional storage** - Lógica de armazenamento

**Funcionalidades:**
- Registro de nomes com limite inicial
- Expansão dinâmica após limite
- Sistema de status personalizável
- Verificação de capacidade

---

## 🧮 Projetos de Apoio

### 📚 **Biblioteca Matemática** - `MathLib.sol`
- **Conceito:** Libraries em Solidity
- **Funcionalidades:** Operações matemáticas reutilizáveis

### 🔢 **Cálculos Diversos**
- **Fatorial** - Implementação de loops e recursão
- **Aritmética Simples** - Operações básicas

### 📊 **Sistema de Notas** - `ScholarHistory.sol`
- **Conceito:** Lógica condicional e validação de dados
- **Funcionalidades:** Classificação automática de notas

## 🛠️ Tecnologias Utilizadas

- **Solidity** ^0.8.30
- **Chainlink Oracles** - Para dados externos
- **Remix IDE** - Desenvolvimento e testes
- **Ethereum Testnet** - Deploy e testes

## 🎯 Objetivos de Aprendizado

Este repositório foi criado para praticar:

1. **Fundamentos do Solidity** - Sintaxe, tipos de dados, modificadores
2. **Padrões de Segurança** - Access control, validações, reentrancy protection
3. **Gestão de Estado** - Mappings, arrays, structs, enums
4. **Integração Externa** - Oracles, interfaces, libraries
5. **Economia de Gas** - Otimizações e melhores práticas
6. **Casos de Uso Reais** - DeFi, NFTs, DAOs, Marketplaces

## 🚀 Como Usar

1. Clone o repositório
2. Abra os contratos no Remix IDE
3. Compile com Solidity ^0.8.30
4. Deploy na testnet de sua escolha
5. Interaja com as funções e teste os cenários

---

**📝 Nota:** Este é um repositório educativo, ou seja, os contratos não devem ser usados em produção.