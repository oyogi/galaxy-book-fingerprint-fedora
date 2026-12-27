<div align="center">

# Leitor de digital do Galaxy Book no Fedora

**Desbloqueie seu Samsung Galaxy Book com o dedo.**

![Fedora 45](https://img.shields.io/badge/Fedora-45-51a2da?logo=fedora&logoColor=white)
[![Versão](https://img.shields.io/github/v/release/oyogi/galaxy-book-fingerprint-fedora?color=1a5fb4&label=vers%C3%A3o)](https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases/latest)
[![CI](https://github.com/oyogi/galaxy-book-fingerprint-fedora/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/oyogi/galaxy-book-fingerprint-fedora/actions/workflows/ci.yml)
[![Licença LGPL-2.1-or-later](https://img.shields.io/badge/licen%C3%A7a-LGPL--2.1--or--later-1a5fb4)](LICENSE)

[Conferir o leitor](#veja-se-serve-no-seu-notebook) · [Instalar](#instalar) · [Remover](#remover) · [English](README.md)

</div>

O pacote inclui o driver do leitor CanvasBio CB2000 (`2df0:0003`) do botão
de ligar do Galaxy Book2 360 e do Book3 360. A [versão disponível](https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases/latest)
é para **Fedora 45 x86_64** com `dnf`, como Workstation ou KDE. O instalador
não atende às edições Atomic.

## Veja se serve no seu notebook

Abra o aplicativo **Terminal**, cole isto e aperte Enter:

```sh
lsusb -d 2df0:0003
```

Se aparecer uma linha, você tem esse leitor. Se não aparecer nada, seu notebook tem outro
leitor e este projeto não vai ajudar.

## Instalar

O [instalador da versão publicada](https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases/latest/download/install.sh) substitui a biblioteca `libfprint` do Fedora e fixa
a versão do pacote. Confira [como verificar o RPM](SECURITY.md) e [como voltar
à versão do Fedora](#remover) antes de prosseguir.

1. No Terminal, cole isto e digite sua senha quando ele pedir:

   ```sh
   curl -fsSL https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases/latest/download/install.sh | bash
   ```

   Se o instalador avisar sobre o `fprintd` ou o leitor não aparecer nas configurações,
   reinicie o notebook e tente de novo.

2. Abra **Configurações → Sistema → Usuários → Autenticação por impressão digital** e
   cadastre seu dedo. Encoste no botão de ligar **sem apertar**, levante e repita até
   terminar.

No KDE Plasma, o segundo passo fica em **Configurações do Sistema → Usuários**.

## Usar

Bloqueie a tela, aperte uma tecla qualquer e encoste o dedo no leitor.

No GNOME, dá para dispensar a tecla e desbloquear com a tela apagada usando o
[Screen-Off Fingerprint](https://github.com/oyogi/screen-off-fingerprint/blob/main/README.pt-BR.md),
um programa à parte e opcional. Com ele, a digital pode funcionar sem que o ícone apareça
na tela de bloqueio.

O dedo também vale quando um programa ou o `sudo` pedir sua senha, e a senha continua
funcionando:

- No [GNOME 51](https://github.com/GNOME/gdm/blob/51.0/NEWS#L9-L12), a tela de login
  não oferece a digital ao ligar o notebook. Entre com a senha para começar a usar a
  digital nos desbloqueios.
- No `sudo`, aperte <kbd>Ctrl</kbd>+<kbd>C</kbd> para digitar a senha.
- Nas outras janelas, o campo da senha aparece depois de 3 toques errados ou 30 segundos.

## Atualizar

Rode de novo o comando de instalação. Faça isso também depois de trocar de versão do
Fedora.

O instalador trava este pacote, porque uma atualização do Fedora tiraria o driver. A trava
também segura as correções do próprio Fedora para ele, então confira de vez em quando se há
[versão nova](https://github.com/oyogi/galaxy-book-fingerprint-fedora/releases).

## Remover

```sh
sudo dnf versionlock delete libfprint && sudo dnf distro-sync -y libfprint
```

## Bom saber

- O leitor é uma comodidade. Ele enxerga só uma parte pequena do dedo e não distingue um
  dedo falso.
- De vez em quando, o leitor leva um ou dois segundos a mais para ficar pronto.
- O teste foi feito num Galaxy Book3 360 (NP730QFG). Suspensão, atualizações e erros de USB
  foram testados em máquinas virtuais, com um leitor simulado. Tem outro modelo?
  [Conte como foi](https://github.com/oyogi/galaxy-book-fingerprint-fedora/issues/new?template=laptop.yml).

## Como funciona

O Fedora conversa com leitores de digital por uma biblioteca chamada
[libfprint](https://fprint.freedesktop.org). O pacote é a libfprint do próprio Fedora com
três [patches](patches): o driver e duas correções que mantêm o leitor funcionando depois
que o notebook dorme. O GitHub monta o pacote à vista de todos, com os arquivos que estão
aqui.

## Créditos

[Kristofer Pagnussat](https://github.com/kpagnussat/canvasbio-cb2000) escreveu o driver e o
[ofereceu à libfprint](https://gitlab.freedesktop.org/libfprint/libfprint/-/merge_requests/687).
Quando ele for aceito lá, o Fedora vai reconhecer o leitor sozinho e você não vai mais
precisar deste projeto.

[Contribuir](CONTRIBUTING.md) · [Mudanças](CHANGELOG.md) · [LGPL-2.1-or-later](COPYRIGHT)

Sem vínculo com a Samsung, a CanvasBio ou o Projeto Fedora.
