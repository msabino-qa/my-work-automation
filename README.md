# QA Automation Suite

![Robot Framework](https://img.shields.io/badge/Framework-Robot%20Framework-brightgreen)
![Selenium](https://img.shields.io/badge/Library-SeleniumLibrary-blue)
![Vercel](https://img.shields.io/badge/Deploy-Vercel-black)

Este repositório contém a suíte de automação de testes de ponta a ponta (E2E) para a plataforma **AgroCenter**. O projeto foi estruturado utilizando boas práticas de engenharia de software para garantir testes estáveis, manutenção centralizada e geração de relatórios executivos unificados para múltiplos parceiros de negócio.

---

## 🚀 Diferenciais Técnicos do Projeto

* **Arquitetura Multi-Tenant / Multi-Ambiente:** Separação dinâmica de variáveis e seletores de elementos exclusivos para diferentes frentes e clientes, evitando duplicação de código e falsos positivos causados por diferenças de layout.
* **Page Objects & Centralização de Elementos:** Uso estratégico de arquivos de recursos (`.resource`) e mapeamento avançado de seletores XPath relativos robustos (evitando IDs dinâmicos).
* **Keywords Customizadas com JavaScript:** Injeção de scripts nativos via `Execute JavaScript` para controle dinâmico do comportamento do navegador (como ajuste de zoom de tela para validação de layouts complexos e dashboards).
* **Pipeline de Relatórios Inteligente (`Rebot`):** Estratégia de compilação que permite executar cenários isolados ou em lote e mergear os outputs (`output.xml`) em um relatório unificado sem sobrescrever execuções anteriores.
* **Dashboard Central na Vercel:** Publicação automatizada de um portal estático (`index.html`) hospedado na Vercel, servindo como hub central para visualização dos relatórios executivos de testes (`report.html`).

---

## 🛠️ Tecnologias e Ferramentas

* **Linguagem/Interpretador:** Python 3.14+
* **Framework principal:** Robot Framework
* **Bibliotecas adicionais:** SeleniumLibrary
* **Infraestrutura/Deploy:** Vercel & Git
* **IDE:** VS Code

---

## 📁 Estrutura de Pastas Operacional

```text
QA-Automation/
├── login/                        # Automação das jornadas de autenticação
├── suits/                        # Suítes principais de casos de teste
│   ├── functions/                    # ID da Task / User Story de referência
│   │   ├── 42478-tela-home-dashboards-filtros_prd.robot
│   │   └── 42478-tela-home-dashboards-filtros_hom.robot
│   └── public/                   # Artefatos públicos compilados para o Dashboard
│       ├── index.html            # Hub Principal do Portal Executivo
│       └── Worksession/
│           ├── PRD/        # Relatórios isolados ambiente PRD
│           └── HOM/       # Relatórios isolados ambiente HOM

⚙️ Como Executar os Testes Localmente
Pré-requisitos
Certifique-se de ter o Python e o Robot Framework instalados no seu ambiente.

1. Clonar o Repositório

Bash
- git clone git@github-novo:msabino-qa/my-work-automation.git
- cd my-work-automation/suits

2. Executar uma Suíte de Testes Específica
Para rodar os testes gerando os resultados estruturados para a pasta pública:
Bash
py -m robot -d ./public/42478/eaware_qas "42478/42478-tela-home-dashboards-filtros_eaware_qa

3 - Mesclar Relatórios de Execuções Diferentes (rebot)
Caso tenha rodado cenários avulsos e queira juntar os logs para manter o histórico unificado:

Bash
py -m robot.rebot -d ./public/42478/eaware_qas ./public/42478/eaware_qas/output.xml ./publi
