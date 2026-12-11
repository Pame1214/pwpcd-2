# WPCD — leitura guiada do código original

Versão de estudo, não executável. Cada linha original é identificada; linhas compactadas recebem uma descrição do bloco. O código original permanece intacto. A chave pública foi substituída por um marcador neste material.

**Linha 1 — Declara HTML5.**

```html
<!doctype html>
```

**Linha 2 — Define idioma e tema inicial.**

```html
<html lang="pt-BR" data-theme="dark">
```

**Linha 3 — Inicia os metadados.**

```html
<head>
```

**Linha 4 — Permite caracteres acentuados.**

```html
<meta charset="utf-8">
```

**Linha 5 — Adapta a página à largura do dispositivo.**

```html
<meta name="viewport" content="width=device-width, initial-scale=1">
```

**Linha 6 — Descrição para mecanismos de busca.**

```html
<meta name="description" content="WPCD — portal de informação, acessibilidade e inclusão.">
```

**Linha 7 — Cor da interface do navegador.**

```html
<meta name="theme-color" content="#101522">
```

**Linha 8 — Título da aba.**

```html
<title>WPCD — Informação sem barreiras</title>
```

**Linha 9 — Inicia as regras de estilo.**

```html
<style>
```

**Linha 10 — Variáveis de cores do tema escuro.**

```css
:root{color-scheme:dark;--bg:#0e1320;--panel:#151d2d;--panel2:#1b263a;--line:#2c394e;--text:#f2f5fc;--muted:#aab9d0;--accent:#a7c7ff;--primary:#a9c8ff;--onprimary:#11233f;--focus:#f9cc76;--hero1:#192f50;--hero2:#172237;--mint:#91e1cd;--violet:#d3b8ff;--gold:#f7d28e;--shadow:0 22px 70px #0003;font-size:16px}
```

**Linha 11 — Sobrescreve as cores no tema claro.**

```css
:root[data-theme=light]{color-scheme:light;--bg:#f4f6fb;--panel:#fff;--panel2:#e9eff9;--line:#c9d4e4;--text:#16243a;--muted:#485a73;--accent:#2052a1;--primary:#254f99;--onprimary:#fff;--focus:#875000;--hero1:#e1ecff;--hero2:#f1f5ff;--mint:#146d5b;--violet:#6943a5;--gold:#85570d;--shadow:0 20px 55px #23416a0d}
```

**Linha 12 — Estilos gerais, navegação, cartões e formulários.**

```css
*{box-sizing:border-box}html{scroll-behavior:smooth;scroll-padding-top:1.5rem}body{margin:0;background:var(--bg);color:var(--text);font-family:system-ui,-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif;line-height:1.65}button,input{font:inherit}button,a,input{touch-action:manipulation}button{cursor:pointer}a{color:var(--accent);text-underline-offset:4px}button:focus-visible,a:focus-visible,input:focus-visible,summary:focus-visible,[tabindex]:focus-visible{outline:3px solid var(--focus);outline-offset:4px}button:disabled{opacity:.65;cursor:wait}[hidden]{display:none!important}svg{display:block}.icon{width:1.25rem;height:1.25rem;flex:none;stroke:currentColor;stroke-width:1.7;fill:none;stroke-linecap:round;stroke-linejoin:round}.skip{position:fixed;top:.5rem;left:.5rem;z-index:20;transform:translateY(-160%);background:var(--primary);color:var(--onprimary);padding:.6rem 1rem;border-radius:8px}.skip:focus{transform:none}.wrap{max-width:1320px;margin:auto;padding:0 2rem}.topbar{border-bottom:1px solid var(--line);background:var(--panel)}.top-inner{min-height:76px;display:flex;align-items:center;justify-content:space-between;gap:1.5rem;flex-wrap:wrap;padding-top:.65rem;padding-bottom:.65rem}.brand{display:flex;align-items:center;gap:.7rem;text-decoration:none;color:var(--text);flex-shrink:0}.brand-mark{display:grid;place-items:center;background:var(--primary);color:var(--onprimary);width:44px;height:44px;border-radius:14px}.brand-mark .icon{width:27px;height:27px;stroke-width:2}.brand strong{display:block;font-size:1.35rem;letter-spacing:.05em;line-height:1.1}.brand small{display:block;color:var(--muted);font-size:.73rem;margin-top:.2rem}.tools{display:flex;align-items:center;gap:.55rem;flex-wrap:wrap}.btn{border:1px solid var(--line);background:var(--panel);color:var(--text);padding:.65rem 1rem;border-radius:10px;min-height:44px;display:inline-flex;align-items:center;justify-content:center;gap:.55rem;font-weight:650;text-decoration:none;line-height:1.35}.btn:hover{background:var(--panel2);border-color:var(--muted)}.btn.primary{background:var(--primary);border-color:var(--primary);color:var(--onprimary)}.btn.primary:hover{filter:brightness(.92)}.btn.square{padding:.55rem;min-width:44px}.font-tools{display:flex;gap:.2rem;padding:.15rem;border:1px solid var(--line);border-radius:10px}.font-tools button{border:0;background:transparent;color:var(--text);min-width:42px;min-height:40px;border-radius:7px;font-weight:700}.font-tools button:hover{background:var(--panel2)}.layout{display:grid;grid-template-columns:220px minmax(0,1fr);gap:2rem;padding-top:2rem;padding-bottom:2rem}.sidebar{align-self:start;position:sticky;top:1.25rem}.nav-label{color:var(--muted);font-size:.72rem;letter-spacing:.13em;text-transform:uppercase;font-weight:750;margin:0 0 .75rem .75rem}.side-nav{display:grid;gap:.3rem}.side-nav a{display:flex;align-items:center;gap:.7rem;text-decoration:none;color:var(--muted);padding:.72rem .75rem;border:1px solid transparent;border-radius:10px;font-weight:550;line-height:1.35;min-height:44px}.side-nav a:hover,.side-nav a[aria-current=page]{color:var(--accent);background:var(--panel2);border-color:var(--line)}.side-note{margin-top:2rem;border:1px solid var(--line);border-radius:14px;padding:1rem;background:var(--panel)}.side-note strong{display:block;font-size:.9rem;margin:.55rem 0 .25rem}.side-note p{font-size:.82rem;margin:0;color:var(--muted)}.side-note .icon{color:var(--mint)}main{min-width:0}.hero{position:relative;isolation:isolate;overflow:hidden;display:grid;grid-template-columns:minmax(0,1fr) minmax(170px,30%);align-items:center;gap:1rem;padding:2.4rem 2.5rem;background:linear-gradient(115deg,var(--hero1),var(--hero2));border:1px solid var(--line);border-radius:22px;box-shadow:var(--shadow)}.eyebrow{display:flex;align-items:center;gap:.55rem;color:var(--accent);font-weight:750;font-size:.75rem;letter-spacing:.13em;text-transform:uppercase;margin:0 0 .7rem}.eyebrow:before{content:"";width:8px;height:8px;background:currentColor;border-radius:50%}h1,h2,h3,p{overflow-wrap:break-word}h1{font-size:clamp(2rem,4.2vw,3.1rem);line-height:1.13;letter-spacing:-.045em;margin:.4rem 0 1rem;max-width:15ch}h1 span{color:var(--accent)}.hero p:not(.eyebrow){color:var(--muted);max-width:56ch;margin:0 0 1.25rem;font-size:1rem}.hero .subnote{font-size:.78rem!important;margin:.65rem 0 0!important}.hero-art{width:100%;max-width:240px;justify-self:center;color:var(--accent);opacity:.93}.search{margin:1.6rem 0 2rem}.search label{display:block;font-weight:700;font-size:.9rem;margin-bottom:.5rem}.searchbox{display:flex;gap:.7rem;align-items:center;border:1px solid var(--line);background:var(--panel);padding:.25rem .85rem;border-radius:12px}.searchbox:focus-within{outline:2px solid var(--focus);outline-offset:2px}.searchbox .icon{color:var(--muted)}.searchbox input{background:transparent;color:var(--text);border:0;outline:none!important;min-height:48px;flex:1;min-width:0;width:100%}.searchbox input::placeholder{color:var(--muted)}.searchbox button{border:0;background:transparent;color:var(--muted);min-height:44px;padding:.3rem .5rem;font-weight:650}.section{margin:0 0 2rem}.section-head{display:flex;justify-content:space-between;align-items:end;gap:1rem;margin-bottom:.9rem}.section-head h2{margin:0;font-size:1.45rem;letter-spacing:-.025em;line-height:1.3}.section-head p{margin:.3rem 0 0;font-size:.88rem;color:var(--muted)}.cat-grid{display:grid;grid-template-columns:repeat(4,minmax(0,1fr));gap:.8rem}.category{display:flex;flex-direction:column;align-items:flex-start;text-align:left;gap:.65rem;padding:1rem;border:1px solid var(--line);border-radius:14px;background:var(--panel);color:var(--text);min-height:165px;transition:background .15s,border-color .15s}.category:hover,.category[aria-pressed=true]{background:var(--panel2);border-color:var(--accent)}.category[aria-pressed=true]{box-shadow:inset 0 0 0 1px var(--accent)}.cat-icon{display:grid;place-items:center;width:42px;height:42px;border-radius:11px;background:var(--panel2);color:var(--accent)}.cat-icon.mint{color:var(--mint)}.cat-icon.violet{color:var(--violet)}.cat-icon.gold{color:var(--gold)}.cat-icon .icon{width:24px;height:24px}.category strong{overflow-wrap:anywhere;min-width:0;max-width:100%;font-size:.95rem;line-height:1.35}.category small{overflow-wrap:anywhere;max-width:100%;color:var(--muted);font-size:.8rem;line-height:1.45}.category .arrow{margin-top:auto;color:var(--accent);width:16px;height:16px}.filters{display:flex;flex-wrap:wrap;gap:.4rem;margin:.5rem 0 1rem}.filter{font-size:.82rem;font-weight:650;min-height:40px;padding:.4rem .8rem;border:1px solid var(--line);background:var(--panel);color:var(--muted);border-radius:99px}.filter:hover,.filter[aria-pressed=true]{color:var(--onprimary);background:var(--primary);border-color:var(--primary)}.article-grid{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:.85rem}.article-card{display:flex;flex-direction:column;background:var(--panel);border:1px solid var(--line);border-radius:15px;padding:1.1rem;min-height:195px}.article-card:hover{border-color:var(--muted)}.tag{font-size:.73rem;font-weight:750;color:var(--accent);letter-spacing:.045em;text-transform:uppercase}.article-card h3{font-size:1.08rem;line-height:1.35;margin:.65rem 0 .4rem}.article-card p{font-size:.86rem;line-height:1.55;color:var(--muted);margin:0 0 1rem}.read{align-self:flex-start;display:inline-flex;gap:.5rem;align-items:center;margin-top:auto;border:0;background:transparent;color:var(--accent);font-weight:700;font-size:.85rem;padding:.5rem 0;min-height:44px;text-align:left}.read:hover{text-decoration:underline}.read .icon{width:16px;height:16px}.notice{border:1px solid var(--line);background:var(--panel);padding:1rem;border-radius:12px;color:var(--muted);font-size:.88rem}.about{display:flex;gap:1rem;align-items:flex-start;padding:1.15rem;border:1px solid var(--line);border-radius:14px;background:var(--panel)}.about h2{font-size:1.1rem;margin:0 0 .3rem}.about p{font-size:.86rem;margin:0;color:var(--muted)}footer{border-top:1px solid var(--line);color:var(--muted);font-size:.8rem;padding:1.3rem 0}footer .wrap{display:flex;justify-content:space-between;gap:1rem;flex-wrap:wrap}dialog{color:var(--text);background:var(--panel);border:1px solid var(--line);border-radius:20px;padding:1.5rem;width:min(92%,460px);max-height:90dvh;overflow:auto;box-shadow:0 24px 100px #0006}dialog::backdrop{background:#080c16b8;backdrop-filter:blur(3px)}dialog.article-dialog{width:min(92%,690px)}.dialog-head{display:flex;justify-content:space-between;gap:1rem;align-items:start}.dialog-head h2{margin:0;line-height:1.3;font-size:1.5rem}.dialog-head .btn{flex:none}.dialog-desc{color:var(--muted);font-size:.9rem;margin:.6rem 0 1.1rem}.auth-tabs{display:grid;grid-template-columns:1fr 1fr;gap:.4rem;background:var(--bg);padding:.3rem;border:1px solid var(--line);border-radius:11px;margin-bottom:1rem}.auth-tabs button{border:1px solid transparent;border-radius:8px;background:transparent;color:var(--muted);min-height:44px;font-weight:700}.auth-tabs button[aria-pressed=true]{background:var(--panel2);color:var(--text);border-color:var(--line)}.field{display:grid;gap:.35rem;margin:.85rem 0}.field label{font-size:.88rem;font-weight:650}.field input{width:100%;border:1px solid var(--line);background:var(--bg);color:var(--text);border-radius:9px;min-height:46px;padding:.7rem}.field small{color:var(--muted);font-size:.78rem}.full{width:100%}.auth-status{min-height:1.5em;color:var(--muted);font-size:.88rem;overflow-wrap:anywhere}.auth-status[data-error=true]{color:var(--gold)}.account-email{overflow-wrap:anywhere}.article-body{color:var(--muted)}.article-body h3{color:var(--text);font-size:1.1rem;margin:1.25rem 0 .25rem}.article-body p{margin:.3rem 0 1rem}.sr-only{position:absolute;width:1px;height:1px;padding:0;margin:-1px;overflow:hidden;clip:rect(0,0,0,0);white-space:nowrap;border:0}.mobile-nav{display:none}
```

**Linha 13 — Adaptação para telas médias.**

```css
@media(max-width:1120px){.cat-grid{grid-template-columns:repeat(2,minmax(0,1fr))}.layout{grid-template-columns:185px minmax(0,1fr);gap:1.3rem}.wrap{padding-left:1.35rem;padding-right:1.35rem}.hero{padding:1.8rem}.article-grid{grid-template-columns:repeat(2,minmax(0,1fr))}}
```

**Linha 14 — Adaptação para celulares.**

```css
@media(max-width:760px){.layout{display:block;padding-top:1rem}.sidebar{position:static;margin-bottom:1rem}.side-note,.nav-label{display:none}.side-nav{display:flex;flex-wrap:wrap;gap:.25rem}.side-nav a{font-size:.82rem;padding:.5rem .65rem}.side-nav .icon{display:none}.top-inner{gap:.65rem}.tools{gap:.35rem}.hero{grid-template-columns:1fr;padding:1.4rem}.hero-art{display:none}.brand small{display:none}.wrap{padding-left:1rem;padding-right:1rem}.hero h1{max-width:none}.article-grid{grid-template-columns:repeat(2,minmax(0,1fr))}.theme-label{display:none}}
```

**Linha 15 — Adaptação para telas pequenas.**

```css
@media(max-width:420px){.article-grid{grid-template-columns:1fr}.category{min-height:145px;padding:.8rem}.top-inner{align-items:flex-start}.brand-mark{width:38px;height:38px}.font-tools button{min-width:36px}.btn{padding:.55rem .75rem}.section-head{align-items:start;flex-direction:column;gap:.2rem}}
```

**Linha 16 — Respeita preferência por movimento reduzido.**

```css
@media(prefers-reduced-motion:reduce){*,*::before,*::after{scroll-behavior:auto!important;transition:none!important;animation:none!important}}
```

**Linha 18 — Estilos do editor administrativo.**

```css
.cat-grid{grid-template-columns:repeat(auto-fit,minmax(min(100%,150px),1fr))}.article-body{line-height:1.8}.article-body p{white-space:pre-wrap}.article-body a{overflow-wrap:anywhere}.admin-list{display:grid;gap:.6rem;margin:1rem 0}.admin-item{border:1px solid var(--line);border-radius:10px;padding:.8rem;display:flex;align-items:center;justify-content:space-between;gap:.6rem;flex-wrap:wrap}.admin-actions{display:flex;gap:.5rem;flex-wrap:wrap}.field textarea,.field select{width:100%;background:var(--bg);color:var(--text);border:1px solid var(--line);border-radius:8px;padding:.65rem;font:inherit}.field textarea:focus-visible,.field select:focus-visible{outline:3px solid var(--focus);outline-offset:2px}.field textarea{resize:vertical;min-height:95px}.field small{display:block;color:var(--muted)}.admin-check{display:flex;gap:.5rem;align-items:center;margin:1rem 0}.admin-check input{width:20px;height:20px}.danger{color:#ffaaaa}.article-body li{margin:.5rem 0}.admin-form{border-top:1px solid var(--line);padding-top:1rem}.admin-form h3{margin-top:0}.admin-form .btn{margin:.2rem}.article-body h3{margin-top:1.7rem}
```

**Linha 19 — Estilos de recuperação e preferências.**

```css
#forgotPassword{margin-top:.6rem}.account-actions{display:grid;gap:.6rem;margin-top:1rem}.preferences{border:1px solid var(--line);border-radius:12px;padding:1rem;margin:1rem 0}.preferences h3{margin:0;font-size:1.05rem}.preferences p{font-size:.8rem;color:var(--muted)}.preferences select{min-height:44px}.account-email{font-weight:650}#recoveryForm .btn{margin-top:.5rem}#authDialog[data-recovery=true] .dialog-head{align-items:start}
```

**Linha 20 — Estilos do gerenciamento de administradores.**

```css
#manageAdminsDialog{width:min(92%,650px)}#adminMembers{display:grid;gap:.6rem}.member-info{min-width:0;overflow-wrap:anywhere}.member-info small{display:block;color:var(--muted);font-size:.78rem}.uid-row{display:flex;gap:.4rem;flex-wrap:wrap;align-items:center}.uid-row input{flex:1;min-width:0}.uid-row .btn{flex:none}.uid-field small{line-height:1.5}.member-info strong{display:block}
```

**Linha 21 — Fecha ou delimita a estrutura correspondente.**

```html
</style>
```

**Linha 22 — Fecha ou delimita a estrutura correspondente.**

```html
</head>
```

**Linha 23 — Fecha ou delimita a estrutura correspondente.**

```html
<body>
```

**Linha 24 — Biblioteca de ícones SVG reutilizáveis.**

```html
<svg xmlns="http://www.w3.org/2000/svg" style="position:absolute;width:0;height:0;overflow:hidden" aria-hidden="true"><defs>
```

**Linha 25 — Define geometria de um ícone SVG.**

```html
<symbol id="i-access" viewBox="0 0 24 24"><circle cx="12" cy="4" r="2"/><path d="M4 8l8 2 8-2M12 10v5m0-1-4 7m4-7 4 7"/></symbol>
```

**Linha 26 — Define geometria de um ícone SVG.**

```html
<symbol id="i-home" viewBox="0 0 24 24"><path d="m3 10 9-7 9 7v10H3zM9 20v-7h6v7"/></symbol>
```

**Linha 27 — Define geometria de um ícone SVG.**

```html
<symbol id="i-grid" viewBox="0 0 24 24"><rect x="3" y="3" width="7" height="7" rx="2"/><rect x="14" y="3" width="7" height="7" rx="2"/><rect x="3" y="14" width="7" height="7" rx="2"/><rect x="14" y="14" width="7" height="7" rx="2"/></symbol>
```

**Linha 28 — Define geometria de um ícone SVG.**

```html
<symbol id="i-book" viewBox="0 0 24 24"><path d="M12 6C9 3 5 3 2 4v15c4-1 7-1 10 2 3-3 6-3 10-2V4c-3-1-7-1-10 2zm0 0v15"/></symbol>
```

**Linha 29 — Define geometria de um ícone SVG.**

```html
<symbol id="i-scale" viewBox="0 0 24 24"><path d="M12 3v18M7 21h10M3 7h18M6 7l-4 8h8L6 7zm12 0-4 8h8l-4-8z"/></symbol>
```

**Linha 30 — Define geometria de um ícone SVG.**

```html
<symbol id="i-heart" viewBox="0 0 24 24"><path d="M20.8 8.6c0-5-6.1-6.5-8.8-2.3C9.3 2.1 3.2 3.6 3.2 8.6c0 4.1 8.8 10.4 8.8 10.4s8.8-6.3 8.8-10.4Z"/></symbol>
```

**Linha 31 — Define geometria de um ícone SVG.**

```html
<symbol id="i-brain" viewBox="0 0 24 24"><path d="M12 4a4 4 0 0 0-7 2.5A4 4 0 0 0 4 14a4 4 0 0 0 4 6 4 4 0 0 0 4-2V4zm0 0a4 4 0 0 1 7 2.5 4 4 0 0 1 1 7.5 4 4 0 0 1-4 6 4 4 0 0 1-4-2M5 9c2 0 3 1 3 3m11-3c-2 0-3 1-3 3"/></symbol>
```

**Linha 32 — Define geometria de um ícone SVG.**

```html
<symbol id="i-search" viewBox="0 0 24 24"><circle cx="10.5" cy="10.5" r="6.5"/><path d="m16 16 5 5"/></symbol>
```

**Linha 33 — Define geometria de um ícone SVG.**

```html
<symbol id="i-arrow" viewBox="0 0 24 24"><path d="M4 12h15m-6-6 6 6-6 6"/></symbol>
```

**Linha 34 — Define geometria de um ícone SVG.**

```html
<symbol id="i-sun" viewBox="0 0 24 24"><circle cx="12" cy="12" r="4"/><path d="M12 2v2m0 16v2M2 12h2m16 0h2M5 5l2 2m10 10 2 2M5 19l2-2M17 7l2-2"/></symbol>
```

**Linha 35 — Define geometria de um ícone SVG.**

```html
<symbol id="i-moon" viewBox="0 0 24 24"><path d="M20 15.5A9 9 0 0 1 8.5 4 9 9 0 1 0 20 15.5z"/></symbol>
```

**Linha 36 — Define geometria de um ícone SVG.**

```html
<symbol id="i-user" viewBox="0 0 24 24"><circle cx="12" cy="8" r="4"/><path d="M4 21v-2a8 8 0 0 1 16 0v2"/></symbol>
```

**Linha 37 — Define geometria de um ícone SVG.**

```html
<symbol id="i-info" viewBox="0 0 24 24"><circle cx="12" cy="12" r="9"/><path d="M12 11v6m0-10v.1"/></symbol>
```

**Linha 38 — Define geometria de um ícone SVG.**

```html
<symbol id="i-x" viewBox="0 0 24 24"><path d="m6 6 12 12M18 6 6 18"/></symbol>
```

**Linha 39 — Fecha ou delimita a estrutura correspondente.**

```html
</defs></svg>
```

**Linha 40 — Atalho de acessibilidade para teclado.**

```html
<a class="skip" href="#main">Pular para o conteúdo</a>
```

**Linha 41 — Cabeçalho do portal.**

```html
<header class="topbar"><div class="wrap top-inner">
```

**Linha 42 — Marca e identificação do portal.**

```html
<a class="brand" href="#inicio" aria-label="WPCD, início"><span class="brand-mark"><svg class="icon" aria-hidden="true"><use href="#i-access"/></svg></span><span><strong>WPCD</strong><small>Informação e acessibilidade</small></span></a>
```

**Linha 43 — Controles de fonte, tema e conta.**

```html
<div class="tools"><div class="font-tools" role="group" aria-label="Tamanho do texto"><button type="button" id="fontDown" aria-label="Diminuir texto">A−</button><button type="button" id="fontReset" aria-label="Restaurar tamanho do texto">A</button><button type="button" id="fontUp" aria-label="Aumentar texto">A+</button></div><button type="button" class="btn" id="theme" aria-label="Ativar tema claro"><svg class="icon" aria-hidden="true"><use id="themeIcon" href="#i-sun"/></svg><span class="theme-label" id="themeLabel">Claro</span></button><button type="button" class="btn primary" id="account"><svg class="icon" aria-hidden="true"><use href="#i-user"/></svg><span id="accountLabel">Entrar</span></button></div>
```

**Linha 44 — Fecha ou delimita a estrutura correspondente.**

```html
</div></header>
```

**Linha 45 — Contêiner da navegação e conteúdo.**

```html
<div class="wrap layout" id="inicio">
```

**Linha 46 — Menu lateral.**

```html
<aside class="sidebar"><p class="nav-label">Navegação</p><nav class="side-nav" aria-label="Navegação principal">
```

**Linha 47 — Link de navegação com ícone e destino.**

```html
<a href="#inicio" aria-current="page"><svg class="icon" aria-hidden="true"><use href="#i-home"/></svg>Início</a>
```

**Linha 48 — Link de navegação com ícone e destino.**

```html
<a href="#categorias"><svg class="icon" aria-hidden="true"><use href="#i-grid"/></svg>Categorias</a>
```

**Linha 49 — Link de navegação com ícone e destino.**

```html
<a href="#conteudos" data-nav-filter="all"><svg class="icon" aria-hidden="true"><use href="#i-book"/></svg>Conteúdos</a>
```

**Linha 50 — Link de navegação com ícone e destino.**

```html
<a href="#conteudos" data-nav-filter="direitos"><svg class="icon" aria-hidden="true"><use href="#i-scale"/></svg>Direitos e leis</a>
```

**Linha 51 — Link de navegação com ícone e destino.**

```html
<a href="#conteudos" data-nav-filter="acessibilidade"><svg class="icon" aria-hidden="true"><use href="#i-access"/></svg>Acessibilidade</a>
```

**Linha 52 — Link de navegação com ícone e destino.**

```html
<a href="#conteudos" data-nav-filter="sensorial"><svg class="icon" aria-hidden="true"><use href="#i-access"/></svg>Deficiências sensoriais</a><a href="#sobre"><svg class="icon" aria-hidden="true"><use href="#i-info"/></svg>Sobre o projeto</a>
```

**Linha 53 — Fecha ou delimita a estrutura correspondente.**

```html
</nav><div class="side-note"><svg class="icon" aria-hidden="true"><use href="#i-heart"/></svg><strong>Aberto a todos</strong><p>O conhecimento não deve ter barreiras. Explore o portal sem precisar criar uma conta.</p></div></aside>
```

**Linha 54 — Conteúdo principal.**

```html
<main id="main" tabindex="-1">
```

**Linha 55 — Apresentação do portal.**

```html
<section class="hero" aria-labelledby="heroTitle"><div><p class="eyebrow">Portal de inclusão</p><h1 id="heroTitle">Informação <span>sem barreiras.</span></h1><p>Conheça diferentes deficiências, encontre informações sobre seus direitos e descubra caminhos para uma sociedade mais acessível.</p><a class="btn primary" href="#categorias">Explorar categorias <svg class="icon" aria-hidden="true"><use href="#i-arrow"/></svg></a><p class="subnote">Acesso gratuito · Sem cadastro obrigatório</p></div>
```

**Linha 56 — Ilustração decorativa.**

```html
<svg class="hero-art" viewBox="0 0 240 240" aria-hidden="true"><circle cx="120" cy="120" r="104" stroke="currentColor" stroke-opacity=".17" fill="none" stroke-dasharray="3 7"/><circle cx="120" cy="120" r="80" stroke="currentColor" stroke-opacity=".24" fill="currentColor" fill-opacity=".04"/><path d="M120 39 191 80 191 160 120 201 49 160 49 80Z" stroke="currentColor" stroke-opacity=".32" fill="none"/><circle cx="120" cy="73" r="14" fill="currentColor"/><path d="M75 99 120 111 165 99M120 111v37m0-11-27 45m27-45 27 45" stroke="currentColor" stroke-width="13" stroke-linecap="round" stroke-linejoin="round" fill="none"/><circle cx="49" cy="80" r="5" fill="currentColor"/><circle cx="191" cy="160" r="5" fill="currentColor"/><circle cx="120" cy="201" r="3" fill="currentColor"/></svg></section>
```

**Linha 57 — Campo de busca.**

```html
<div class="search" role="search"><label for="search">O que você procura?</label><div class="searchbox"><svg class="icon" aria-hidden="true"><use href="#i-search"/></svg><input type="search" id="search" placeholder="Ex.: mobilidade reduzida, direitos, inclusão..." aria-controls="articleGrid" autocomplete="off"><button id="clearSearch" type="button" hidden>Limpar</button></div></div>
```

**Linha 58 — Seção de categorias.**

```html
<section id="categorias" class="section" aria-labelledby="catTitle"><div class="section-head"><div><h2 id="catTitle">Explore por categoria</h2><p>Encontre assuntos de acordo com o que você precisa.</p></div></div><div class="cat-grid" id="categoryGrid">
```

**Linha 59 — Botão de categoria com identificador usado pelo filtro.**

```html
<button type="button" class="category" data-filter="fisica" aria-pressed="false"><span class="cat-icon"><svg class="icon" aria-hidden="true"><use href="#i-access"/></svg></span><strong>Deficiência física</strong><small>Mobilidade e barreiras físicas.</small><svg class="icon arrow" aria-hidden="true"><use href="#i-arrow"/></svg></button>
```

**Linha 60 — Botão de categoria com identificador usado pelo filtro.**

```html
<button type="button" class="category" data-filter="mental" aria-pressed="false"><span class="cat-icon violet"><svg class="icon" aria-hidden="true"><use href="#i-brain"/></svg></span><strong>Cognição e neurodesenvolvimento</strong><small>Informação, compreensão e apoio.</small><svg class="icon arrow" aria-hidden="true"><use href="#i-arrow"/></svg></button>
```

**Linha 61 — Botão de categoria com identificador usado pelo filtro.**

```html
<button type="button" class="category" data-filter="sensorial" aria-pressed="false"><span class="cat-icon mint"><svg class="icon" aria-hidden="true"><use href="#i-access"/></svg></span><strong>Deficiências sensoriais</strong><small>Visão, audição e comunicação.</small><svg class="icon arrow" aria-hidden="true"><use href="#i-arrow"/></svg></button><button type="button" class="category" data-filter="direitos" aria-pressed="false"><span class="cat-icon gold"><svg class="icon" aria-hidden="true"><use href="#i-scale"/></svg></span><strong>Direitos e legislação</strong><small>Leis, inclusão e garantias.</small><svg class="icon arrow" aria-hidden="true"><use href="#i-arrow"/></svg></button>
```

**Linha 62 — Botão de categoria com identificador usado pelo filtro.**

```html
<button type="button" class="category" data-filter="acessibilidade" aria-pressed="false"><span class="cat-icon mint"><svg class="icon" aria-hidden="true"><use href="#i-heart"/></svg></span><strong>Acessibilidade</strong><small>Boas práticas para incluir todos.</small><svg class="icon arrow" aria-hidden="true"><use href="#i-arrow"/></svg></button>
```

**Linha 63 — Fecha ou delimita a estrutura correspondente.**

```html
</div></section>
```

**Linha 64 — Catálogo de artigos e filtros.**

```html
<section class="section" id="conteudos" aria-labelledby="contentTitle"><div class="section-head"><div><h2 id="contentTitle" tabindex="-1">Conteúdos para você</h2><p>Informações, orientações práticas e fontes para aprofundar a leitura.</p></div><span id="resultCount" class="tag" role="status" aria-live="polite"></span></div><div class="filters" id="filters" role="group" aria-label="Filtrar conteúdos"><button class="filter" type="button" data-filter="all" aria-pressed="true">Todos</button><button class="filter" type="button" data-filter="fisica" aria-pressed="false">Física</button><button class="filter" type="button" data-filter="mental" aria-pressed="false">Cognição</button><button class="filter" type="button" data-filter="sensorial" aria-pressed="false">Sensorial</button><button class="filter" type="button" data-filter="direitos" aria-pressed="false">Direitos</button><button class="filter" type="button" data-filter="acessibilidade" aria-pressed="false">Acessibilidade</button></div><p class="notice" id="catalogStatus" role="status">Carregando catálogo...</p><div class="article-grid" id="articleGrid"></div><p class="notice" id="empty" hidden>Nenhum conteúdo encontrado. Tente outro termo ou selecione outra categoria.</p><noscript><p class="notice">Ative o JavaScript para pesquisar e abrir os conteúdos e acessar sua conta.</p></noscript></section>
```

**Linha 65 — Informações sobre o projeto.**

```html
<section class="about" id="sobre" aria-labelledby="aboutTitle"><span class="cat-icon mint"><svg class="icon" aria-hidden="true"><use href="#i-info"/></svg></span><div><h2 id="aboutTitle">Sobre o WPCD</h2><p>Projeto de Trabalho de Conclusão de Curso do Técnico em Informática Integrado ao Ensino Médio do IFSP — Campus Votuporanga. O objetivo é facilitar o acesso a informações sobre deficiências, direitos e inclusão social. Os artigos são informativos e incluem referências externas.</p></div></section>
```

**Linha 66 — Fecha ou delimita a estrutura correspondente.**

```html
</main></div>
```

**Linha 67 — Rodapé.**

```html
<footer><div class="wrap"><span>WPCD · IFSP Campus Votuporanga · 2026</span><span>Portal informativo · WPCD V0.4.4</span></div></footer>
```

**Linha 68 — Janela de autenticação.**

```html
<dialog id="authDialog" aria-labelledby="authTitle"><div class="dialog-head"><h2 id="authTitle">Acesse sua conta</h2><button type="button" class="btn square" data-close="authDialog" aria-label="Fechar conta"><svg class="icon" aria-hidden="true"><use href="#i-x"/></svg></button></div>
```

**Linha 69 — Formulário para visitantes.**

```html
<div id="authGuest"><p class="dialog-desc">A conta permite acessar sua área pessoal. Você pode explorar o portal sem entrar.</p><div class="auth-tabs" role="group" aria-label="Modo de autenticação"><button type="button" id="loginTab" aria-pressed="true">Entrar</button><button type="button" id="signupTab" aria-pressed="false">Criar conta</button></div><form id="authForm"><div class="field"><label for="email">E-mail</label><input id="email" type="email" required autocomplete="email" placeholder="voce@exemplo.com"></div><div class="field" id="passwordField"><label for="password">Senha</label><input id="password" type="password" required autocomplete="current-password" aria-describedby="passwordHelp"><small id="passwordHelp">Informe sua senha. Novas senhas devem ter no mínimo 8 caracteres.</small></div><button type="submit" class="btn primary full" id="authSubmit">Entrar</button></form><button type="button" class="btn full" id="forgotPassword">Esqueci minha senha</button></div>
```

**Linha 70 — Área do usuário autenticado.**

```html
<div id="authUser" hidden><p class="dialog-desc">Sessão autenticada no Supabase.</p><p class="account-email" id="userEmail"></p><form id="preferencesForm" class="preferences"><h3>Personalizar minha experiência</h3><p>Preferências opcionais, salvas na sua conta e disponíveis em outros dispositivos. Não informe diagnósticos ou informações de saúde.</p><div class="field"><label for="displayName">Nome de exibição</label><input id="displayName" autocomplete="nickname" maxlength="60" placeholder="Como deseja ser chamado?"></div><div class="field"><label for="prefTheme">Tema</label><select id="prefTheme"><option value="dark">Escuro (padrão)</option><option value="light">Claro</option></select></div><div class="field"><label for="prefFont">Tamanho do texto</label><select id="prefFont"><option value="100">100%</option><option value="110">110%</option><option value="120">120%</option><option value="130">130%</option><option value="140">140%</option><option value="150">150%</option></select></div><div class="field"><label for="prefTopic">Assunto em destaque (opcional)</label><select id="prefTopic"><option value="all">Todos os assuntos</option><option value="fisica">Deficiência física</option><option value="mental">Cognição e neurodesenvolvimento</option><option value="sensorial">Deficiências sensoriais</option><option value="direitos">Direitos e legislação</option><option value="acessibilidade">Acessibilidade</option></select><small>Prioriza artigos dessa categoria, sem ocultar os demais. Esta preferência não é um registro de deficiência.</small></div><button type="submit" class="btn primary full" id="savePreferences">Salvar preferências</button></form><div class="account-actions"><button type="button" class="btn primary full" id="adminOpen" hidden>Gerenciar conteúdos</button><button type="button" class="btn full" id="manageAdmins" hidden>Gerenciar administradores</button><button type="button" class="btn full" id="logout">Sair da conta</button></div></div>
```

**Linha 71 — Formulário de redefinição de senha.**

```html
<form id="recoveryForm" hidden><p class="dialog-desc">Crie uma nova senha para sua conta. Use pelo menos 8 caracteres.</p><div class="field"><label for="newPassword">Nova senha</label><input id="newPassword" type="password" required minlength="8" autocomplete="new-password"></div><div class="field"><label for="confirmPassword">Confirme a nova senha</label><input id="confirmPassword" type="password" required minlength="8" autocomplete="new-password"></div><button type="submit" class="btn primary full" id="resetSubmit">Alterar senha</button><button type="button" class="btn full" id="cancelRecovery">Cancelar recuperação e sair</button></form><p class="auth-status" id="authStatus" role="status" aria-live="polite"></p></dialog>
```

**Linha 72 — Janela de gestão de usuários.**

```html
<dialog id="manageAdminsDialog" aria-labelledby="manageAdminsTitle"><div class="dialog-head"><h2 id="manageAdminsTitle">Gerenciar administradores</h2><button type="button" class="btn square" data-close="manageAdminsDialog" aria-label="Fechar administração de contas">×</button></div><p class="dialog-desc">Administradores podem publicar e excluir conteúdos e conceder ou remover permissões de outros administradores. Conceda acesso apenas a pessoas de confiança.</p><form id="promoteForm"><div class="field"><label for="promoteUid">ID (UID) da conta existente</label><input id="promoteUid" required maxlength="36" autocomplete="off" spellcheck="false" placeholder="xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"><small>Use o UID da lista abaixo ou pesquise pelo e-mail da pessoa. Confirme sua identidade antes de conceder acesso.</small></div><button type="submit" class="btn primary full" id="promoteSubmit">Adicionar administrador</button></form><p class="auth-status" id="memberStatus" role="status" aria-live="polite"></p><div class="section-head"><h3>Usuários cadastrados</h3><button type="button" class="btn" id="refreshAdmins">Atualizar</button></div><form id="memberSearchForm"><div class="field"><label for="memberSearch">Pesquisar por e-mail ou UID</label><div class="uid-row"><input id="memberSearch" type="search" maxlength="200" placeholder="E-mail ou ID da conta"><button type="submit" class="btn" id="memberSearchSubmit">Pesquisar</button></div></div></form><div id="adminMembers"></div><div class="uid-row" style="justify-content:space-between;margin-top:1rem"><button type="button" class="btn" id="membersPrev" disabled>Anterior</button><span id="membersPage" role="status"></span><button type="button" class="btn" id="membersNext" disabled>Próxima</button></div></dialog>
```

**Linha 73 — Janela de leitura de artigo.**

```html
<dialog id="articleDialog" class="article-dialog" aria-labelledby="articleTitle"><div class="dialog-head"><div><span class="tag" id="articleTag"></span><h2 id="articleTitle"></h2></div><button type="button" class="btn square" data-close="articleDialog" aria-label="Fechar conteúdo"><svg class="icon" aria-hidden="true"><use href="#i-x"/></svg></button></div><div id="articleBody" class="article-body"></div><p class="notice">Informação educativa. Não substitui avaliação profissional de saúde ou orientação jurídica individual.</p><button type="button" class="btn" data-close="articleDialog">Voltar aos conteúdos</button></dialog>
```

**Linha 74 — Editor administrativo.**

```html
<dialog id="adminDialog" class="article-dialog" aria-labelledby="adminTitle"><div class="dialog-head"><h2 id="adminTitle">Gerenciar conteúdos</h2><button type="button" class="btn square" data-close="adminDialog" aria-label="Fechar administração">×</button></div><p class="dialog-desc">Crie, revise, publique ou exclua artigos. Alterações são gravadas no Supabase.</p><button type="button" class="btn primary" id="newArticle">+ Novo conteúdo</button><p class="auth-status" id="adminStatus" role="status"></p><div class="admin-list" id="adminList"></div><form id="editor" class="admin-form" novalidate hidden><h3 id="editorTitle" tabindex="-1">Novo conteúdo</h3><div class="field"><label for="editTitle">Título</label><input id="editTitle" required maxlength="180"></div><div class="field"><label for="editCat">Categoria</label><select id="editCat"></select></div><div class="field"><label for="editDesc">Resumo</label><textarea id="editDesc" required maxlength="500"></textarea></div><div class="field"><label for="editBody">Texto do artigo</label><small>Escreva o texto normalmente. Se quiser dividir em seções, use ## Título em uma linha separada.</small><textarea id="editBody" required rows="12" placeholder="## O que é?&#10;Explicação...&#10;&#10;## Dicas&#10;Orientações..."></textarea></div><div class="field"><label for="editSources">Fontes</label><small>Cole um link http:// ou https:// por linha. Se quiser, adicione um nome antes do link: Nome | https://endereco.</small><textarea id="editSources" required rows="5"></textarea></div><label class="admin-check"><input type="checkbox" id="editPublished"> Publicar para todos os visitantes</label><p class="dialog-desc">Desmarcado: salva como rascunho, visível somente no painel administrativo.</p><p class="auth-status" id="editorStatus" role="status" aria-live="polite"></p><button type="submit" class="btn primary" id="saveArticle">Salvar conteúdo</button><button type="button" class="btn" id="cancelEdit">Cancelar</button></form></dialog>
```

**Linha 75 — Carrega a biblioteca oficial Supabase JS v2.**

```html
<script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>
```

**Linha 76 — Fecha ou delimita a estrutura correspondente.**

```html
<script>
```

**Linha 77 — Ativa modo estrito do JavaScript.**

```js
'use strict';
```

**Linha 78 — Atalho para localizar elementos pelo ID.**

```js
const $=id=>document.getElementById(id);
```

**Linha 79 — Gera marcação SVG para um ícone.**

```js
const icon=name=>`<svg class="icon" aria-hidden="true"><use href="#i-${name}"/></svg>`;
```

**Linha 80 — Encapsula armazenamento local e trata falhas.**

```js
const storage={get(key){try{return localStorage.getItem(key)}catch{return null}},set(key,val){try{localStorage.setItem(key,val)}catch{}}};
```

**Linha 81 — Comentário original.**

```js
// Preferências de interface, armazenadas apenas neste navegador.
```

**Linha 82 — Recupera tema salvo.**

```js
let theme=storage.get('wpcd-theme')==='light'?'light':'dark';
```

**Linha 83 — Atualiza tema, ícone e rótulo.**

```js
function applyTheme(){document.documentElement.dataset.theme=theme;$('themeIcon').setAttribute('href',theme==='dark'?'#i-sun':'#i-moon');$('themeLabel').textContent=theme==='dark'?'Claro':'Escuro';$('theme').setAttribute('aria-label',theme==='dark'?'Ativar tema claro':'Ativar tema escuro');document.querySelector('meta[name=theme-color]').content=theme==='dark'?'#101522':'#f4f6fb'}
```

**Linha 84 — Alterna e salva tema ao clicar.**

```js
applyTheme();$('theme').addEventListener('click',()=>{theme=theme==='dark'?'light':'dark';storage.set('wpcd-theme',theme);applyTheme()});
```

**Linha 85 — Recupera e limita tamanho da fonte.**

```js
let fontSize=Number(storage.get('wpcd-font'))||100;fontSize=Math.max(100,Math.min(150,fontSize));
```

**Linha 86 — Aplica e persiste tamanho da fonte.**

```js
function font(n){fontSize=Math.max(100,Math.min(150,n));document.documentElement.style.fontSize=fontSize+'%';storage.set('wpcd-font',fontSize)}
```

**Linha 87 — Conecta botões de tamanho de texto.**

```js
font(fontSize);$('fontDown').onclick=()=>font(fontSize-10);$('fontReset').onclick=()=>font(100);$('fontUp').onclick=()=>font(fontSize+10);
```

**Linha 88 — Mapeia identificadores de categorias para nomes.**

```js
const labels={fisica:'Deficiência física',mental:'Cognição e neurodesenvolvimento',sensorial:'Deficiências sensoriais',direitos:'Direitos e legislação',acessibilidade:'Acessibilidade'};
```

**Linha 89 — Catálogo de reserva usado quando o banco está indisponível.**

```js
const seed=[{"id": "mobilidade", "cat": "fisica", "title": "Mobilidade reduzida", "description": "Barreiras à locomoção, recursos de apoio e atitudes que favorecem a autonomia.", "body": [["O que significa?", "É uma dificuldade de movimentação que pode ser temporária ou permanente. Uma pessoa com lesão, gestante ou idosa também pode apresentar mobilidade reduzida. Nem toda pessoa com mobilidade reduzida tem uma deficiência; a definição jurídica de deficiência considera impedimentos de longo prazo e as barreiras à participação."], ["Barreiras no cotidiano", "Degraus sem alternativa, pisos irregulares, portas estreitas, balcões altos e ônibus sem acesso podem impedir deslocamentos independentes. Fadiga, dor e dificuldade de equilíbrio também podem influenciar a maneira como alguém se desloca."], ["Dicas de convivência", "Pergunte se a pessoa deseja ajuda antes de tocar em seu corpo, cadeira ou andador. Respeite seu ritmo. Mantenha rampas e áreas de circulação livres, disponibilize assentos e informe antecipadamente as condições de acesso a eventos. Não presuma que toda pessoa que usa cadeira de rodas seja incapaz de caminhar."], ["Onde buscar apoio", "A unidade básica de saúde (UBS) pode orientar sobre avaliação, reabilitação e encaminhamento para serviços especializados. Acessibilidade e mobilidade são direitos previstos na LBI."]], "sources": [{"label": "Lei Brasileira de Inclusão — Lei 13.146/2015", "url": "https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2015/lei/l13146.htm"}, {"label": "Ministério da Saúde — Saúde da Pessoa com Deficiência", "url": "https://www.gov.br/saude/pt-br/assuntos/saude-de-a-z/s/saude-da-pessoa-com-deficiencia/"}, {"label": "MDHC — Barreiras e acessibilidade no cotidiano", "url": "https://www.gov.br/mdh/pt-br/assuntos/noticias/2026/defeso-eleitoral/agosto/acessibilidade-e-direito-entenda-as-barreiras-que-afetam-o-cotidiano-das-pessoas-com-deficiencia"}], "published": true}, {"id": "fisica", "cat": "fisica", "title": "Deficiência física", "description": "Entenda alterações motoras, diferentes necessidades de apoio e acessibilidade física.", "body": [["O que é?", "Pode envolver alterações de segmentos do corpo que afetam funções motoras, como locomoção, alcance, equilíbrio ou manipulação de objetos. Pode ser congênita ou adquirida, por exemplo após doença ou lesão. A amputação e alterações motoras decorrentes de paralisia cerebral são exemplos; as experiências são variadas."], ["Impactos e recursos", "A pessoa pode usar cadeira de rodas, próteses, órteses, bengalas ou nenhum equipamento. Algumas precisam de adaptações para escrever, cozinhar ou usar transporte; outras realizam essas atividades sem apoio. Equipamentos assistivos devem atender às necessidades e preferências individuais."], ["Dicas para escola, trabalho e casa", "Ofereça espaços de circulação livres e mobiliário adequado. Posicione materiais ao alcance, ofereça alternativas à escrita manual quando necessário e combine pausas. Converse diretamente com a pessoa e não com quem a acompanha. Nunca movimente equipamentos de mobilidade sem autorização."], ["Acesso a serviços", "O SUS oferece atenção integral e serviços de reabilitação conforme avaliação e fluxos locais. A UBS pode indicar o caminho para um Centro Especializado em Reabilitação (CER)."]], "sources": [{"label": "Ministério da Saúde — Saúde da Pessoa com Deficiência", "url": "https://www.gov.br/saude/pt-br/assuntos/saude-de-a-z/s/saude-da-pessoa-com-deficiencia/"}, {"label": "Governo federal — Cartilha de acessibilidade gov.br", "url": "https://www.gov.br/gestaodeconteudo/pt-br/manuais-e-tutoriais/diretrizes-para-edicao-de-conteudo/cartilha-de-acessibilidade-gov.br"}, {"label": "MDHC — Barreiras e acessibilidade no cotidiano", "url": "https://www.gov.br/mdh/pt-br/assuntos/noticias/2026/defeso-eleitoral/agosto/acessibilidade-e-direito-entenda-as-barreiras-que-afetam-o-cotidiano-das-pessoas-com-deficiencia"}], "published": true}, {"id": "autismo", "cat": "mental", "title": "Transtorno do Espectro Autista (TEA)", "description": "Comunicação, sensibilidades sensoriais, rotina e apoio respeitoso às pessoas autistas.", "body": [["O que é o TEA?", "É uma condição do neurodesenvolvimento que envolve diferenças na comunicação e interação social, além de padrões repetitivos ou interesses restritos. As características e necessidades de apoio variam amplamente. Algumas pessoas falam, outras usam comunicação alternativa; autismo não equivale automaticamente a deficiência intelectual."], ["Como pode aparecer no cotidiano", "Ruídos, luzes, cheiros ou mudanças inesperadas podem gerar desconforto. Algumas pessoas precisam de previsibilidade, mais tempo para responder ou intervalos para recuperar-se de sobrecarga. Movimentos repetitivos podem ajudar na autorregulação e não devem ser reprimidos apenas por parecerem diferentes."], ["Dicas práticas", "Pergunte quais formas de comunicação e adaptações a pessoa prefere. Avise mudanças com antecedência, dê instruções claras, reduza estímulos quando solicitado e permita pausas. Não force contato visual, toque ou socialização. Durante uma sobrecarga, reduza demandas e ofereça um espaço tranquilo, respeitando a vontade e a segurança da pessoa."], ["Avaliação e direitos", "A avaliação diagnóstica é clínica e deve ser feita por profissionais qualificados. Procure a UBS para orientação. A Lei 12.764/2012 reconhece a pessoa autista como pessoa com deficiência para efeitos legais; as condições de acesso a cada benefício devem ser verificadas separadamente."]], "sources": [{"label": "Ministério da Saúde — Autismo", "url": "https://www.gov.br/saude/pt-br/assuntos/saude-de-a-a-z/a/autismo"}, {"label": "OMS — Autism", "url": "https://www.who.int/news-room/fact-sheets/detail/Autism-spectrum-disorders"}, {"label": "Lei 12.764/2012", "url": "https://www.planalto.gov.br/ccivil_03/_ato2011-2014/2012/lei/l12764.htm?sck=direto"}], "published": true}, {"id": "intelectual", "cat": "mental", "title": "Deficiência intelectual", "description": "Aprendizagem, habilidades adaptativas e apoios para a vida diária.", "body": [["O que é?", "Envolve limitações no funcionamento intelectual e nas habilidades adaptativas, com início no período do desenvolvimento. Essas habilidades abrangem aspectos conceituais, sociais e práticos, como compreender informações, administrar tarefas e lidar com situações novas. Não se define apenas por um teste de inteligência."], ["Necessidades de apoio", "Algumas pessoas precisam de apoio para planejar atividades ou lidar com dinheiro; outras necessitam de suporte mais frequente. Compreensão e autonomia podem ser favorecidas por oportunidades de aprendizagem, recursos acessíveis e apoios individualizados. Deficiência intelectual não é sinônimo de transtorno mental."], ["Como facilitar a comunicação", "Use frases claras e concretas, divida tarefas em passos, demonstre exemplos e dê tempo para a resposta. Confirme se a explicação ficou clara sem infantilizar. Utilize imagens ou rotinas visuais se forem úteis. Respeite as escolhas e a idade da pessoa."], ["Educação e avaliação", "Adaptações pedagógicas e apoio à participação na escola devem considerar necessidades reais. A investigação de dificuldades de desenvolvimento deve ser feita por profissionais; não use listas de características para autodiagnóstico."]], "sources": [{"label": "Ministério da Saúde — Protocolo de deficiência intelectual", "url": "https://bvsms.saude.gov.br/bvs/saudelegis/Saes/2020/poc0021_03_12_2020.html"}, {"label": "Prefeitura de São Paulo — conceitos e avaliação", "url": "https://legislacao.prefeitura.sp.gov.br/nota-tecnica-secretaria-municipal-de-assistencia-e-desenvolvimento-social-smads-2-de-30-de-dezembro-de-2025/consolidado"}, {"label": "Lei Brasileira de Inclusão — Lei 13.146/2015", "url": "https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2015/lei/l13146.htm"}], "published": true}, {"id": "down", "cat": "mental", "title": "Síndrome de Down", "description": "Trissomia do cromossomo 21, desenvolvimento, saúde e inclusão ao longo da vida.", "body": [["O que é?", "A síndrome de Down é uma condição genética associada a material adicional do cromossomo 21. Pode estar associada a deficiência intelectual e a diferenças no desenvolvimento motor e da linguagem. Cada pessoa apresenta características e capacidades próprias."], ["Saúde e desenvolvimento", "O acompanhamento de saúde ao longo da vida é importante. Profissionais avaliam aspectos como audição, visão, coração, tireoide e desenvolvimento de acordo com a idade e as necessidades individuais. Intervenções e apoios devem ser definidos com a equipe de saúde e a pessoa ou família."], ["Dicas para inclusão", "Ofereça oportunidades de brincar, estudar, trabalhar e conviver com pessoas da mesma faixa etária. Use explicações concretas, recursos visuais quando úteis e tempo adequado para a aprendizagem. Não limite expectativas por causa do diagnóstico. Incentive decisões e participação nas atividades cotidianas."], ["Onde buscar orientação", "A UBS é uma porta de entrada para cuidados de rotina e encaminhamentos. As diretrizes nacionais de atenção à pessoa com síndrome de Down orientam o acompanhamento em diferentes etapas da vida."]], "sources": [{"label": "Ministério da Saúde — Diretrizes de atenção à pessoa com síndrome de Down", "url": "https://www.gov.br/saude/pt-br/assuntos/saude-de-a-a-z/s/saude-da-pessoa-com-deficiencia/publicacoes/diretrizes-de-atencao-a-pessoa-com-sindrome-de-down.pdf/view"}, {"label": "Ministério da Saúde — Saúde da Pessoa com Deficiência", "url": "https://www.gov.br/saude/pt-br/assuntos/saude-de-a-z/s/saude-da-pessoa-com-deficiencia/"}], "published": true}, {"id": "visual", "cat": "sensorial", "title": "Deficiência visual", "description": "Cegueira, baixa visão, tecnologias assistivas e orientação segura.", "body": [["O que é?", "A deficiência visual inclui situações de cegueira e baixa visão. Na baixa visão, pode haver visão residual útil para ler, reconhecer formas ou se orientar com adaptações. Alterações de campo visual, contraste ou sensibilidade à luz podem afetar atividades de maneiras diferentes."], ["Barreiras e tecnologias", "Textos pequenos, imagens sem descrição e obstáculos não sinalizados dificultam a participação. Leitores de tela, ampliadores, Braille, bengalas e recursos de orientação são exemplos de apoios possíveis; nem toda pessoa usa os mesmos recursos."], ["Dicas de convivência", "Identifique-se ao iniciar uma conversa. Ofereça ajuda verbalmente e pergunte como guiar; não agarre ou puxe a pessoa. Descreva degraus e obstáculos quando estiver auxiliando. Não distraia cães-guia em serviço. Em materiais digitais, escreva textos alternativos úteis e evite transmitir informação apenas por cor."], ["Saúde e direitos", "A UBS pode orientar encaminhamento para avaliação oftalmológica e reabilitação visual. No Brasil, a Lei 14.126/2021 classifica a visão monocular como deficiência sensorial visual para efeitos legais; requisitos específicos de benefícios continuam aplicáveis."]], "sources": [{"label": "OMS — Blindness and vision impairment", "url": "https://www.who.int/news-room/fact-sheets/detail/Blindness-and-visual-impairment"}, {"label": "Lei 14.126/2021", "url": "https://www.planalto.gov.br/ccivil_03/_ato2019-2022/2021/lei/l14126.htm"}, {"label": "Governo federal — Cartilha de acessibilidade gov.br", "url": "https://www.gov.br/gestaodeconteudo/pt-br/manuais-e-tutoriais/diretrizes-para-edicao-de-conteudo/cartilha-de-acessibilidade-gov.br"}, {"label": "MDHC — Barreiras e acessibilidade no cotidiano", "url": "https://www.gov.br/mdh/pt-br/assuntos/noticias/2026/defeso-eleitoral/agosto/acessibilidade-e-direito-entenda-as-barreiras-que-afetam-o-cotidiano-das-pessoas-com-deficiencia"}], "published": true}, {"id": "auditiva", "cat": "sensorial", "title": "Deficiência auditiva e surdez", "description": "Diferentes formas de ouvir e comunicar, Libras e adaptações no cotidiano.", "body": [["O que é?", "A perda auditiva pode variar de leve a profunda, atingir um ou ambos os ouvidos e ocorrer em diferentes fases da vida. Há pessoas que se comunicam principalmente em Libras, outras pela fala, escrita ou combinações de recursos. Surdez também pode estar ligada a identidade cultural e linguística."], ["Barreiras e recursos", "Conversas em locais barulhentos, avisos apenas sonoros e vídeos sem legenda podem excluir pessoas. Aparelhos auditivos, implantes, legendas, sistemas de transmissão de áudio e interpretação em Libras são possibilidades que dependem da pessoa e do contexto."], ["Dicas práticas", "Pergunte qual forma de comunicação é preferida. Fale de frente, com iluminação suficiente, sem gritar ou cobrir a boca. Reduza ruído e evite que várias pessoas falem juntas. Disponibilize avisos escritos, legendas e intérprete quando necessário. Não presuma que toda pessoa surda saiba fazer leitura labial."], ["Direitos e atendimento", "A Lei 10.436/2002 reconhece Libras como meio legal de comunicação e expressão. A Lei 14.768/2023 trata da definição de deficiência auditiva. A UBS pode orientar acesso a avaliação auditiva e reabilitação."]], "sources": [{"label": "OMS — Deafness and hearing loss", "url": "https://www.who.int/news-room/fact-sheets/detail/deafness-and-hearing-loss"}, {"label": "Lei de Libras — Lei 10.436/2002", "url": "https://www.planalto.gov.br/ccivil_03/leis/2002/l10436.htm?EPU=false"}, {"label": "Lei 14.768/2023", "url": "https://www.planalto.gov.br/ccivil_03/_ato2023-2026/2023/lei/l14768.htm"}, {"label": "Governo federal — Cartilha de acessibilidade gov.br", "url": "https://www.gov.br/gestaodeconteudo/pt-br/manuais-e-tutoriais/diretrizes-para-edicao-de-conteudo/cartilha-de-acessibilidade-gov.br"}], "published": true}, {"id": "lbi", "cat": "direitos", "title": "Lei Brasileira de Inclusão (LBI)", "description": "O Estatuto da Pessoa com Deficiência e os direitos à igualdade, educação, trabalho e acessibilidade.", "body": [["Qual é a finalidade?", "A Lei 13.146/2015 busca garantir participação social e exercício dos direitos em igualdade. Seu artigo 2º considera a interação entre impedimentos de longo prazo e barreiras sociais ou ambientais. O artigo 4º protege contra discriminação, inclusive a recusa de adaptações razoáveis."], ["Educação e trabalho", "Os artigos 27 e 28 tratam da educação inclusiva, acessibilidade e apoios à aprendizagem. As instituições privadas não podem cobrar valores extras pelo cumprimento das medidas previstas no artigo 28, §1º. O artigo 34 protege o direito ao trabalho em ambiente inclusivo e acessível, sem discriminação."], ["Acessibilidade", "A lei trata de barreiras arquitetônicas, nos transportes, nas comunicações e nas atitudes. O artigo 63 exige acessibilidade nos sites mantidos por empresas com sede ou representação comercial no Brasil ou por órgãos de governo."], ["Como agir diante de uma barreira", "Registre a situação, solicite atendimento acessível e procure os canais de ouvidoria da instituição. A Defensoria Pública ou o Ministério Público podem orientar sobre violações de direitos, conforme o caso. A legislação deve ser consultada na íntegra para situações específicas."]], "sources": [{"label": "Lei Brasileira de Inclusão — Lei 13.146/2015", "url": "https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2015/lei/l13146.htm"}, {"label": "MDHC — Guia Prático de Direitos de Acessibilidade", "url": "https://www.gov.br/mdh/pt-br/navegue-por-temas/pessoa-com-deficiencia/publicacoes/guia-pratico-de-direitos-de-acessibilidade"}], "published": true}, {"id": "lei-tea", "cat": "direitos", "title": "Direitos da pessoa autista", "description": "Lei Berenice Piana, inclusão escolar e identificação da pessoa com TEA.", "body": [["Lei 12.764/2012", "Institui a política nacional de proteção dos direitos da pessoa autista. Reconhece o TEA como deficiência para os efeitos legais, garantindo acesso às proteções aplicáveis, sem que todos os benefícios sejam automaticamente concedidos."], ["Educação e saúde", "A legislação assegura acesso à educação e à saúde. Em classes comuns de ensino regular, há direito a acompanhante especializado quando demonstrada necessidade, conforme a lei. O apoio deve atender às necessidades reais de participação."], ["Identificação e prioridade", "A Ciptea, Carteira de Identificação da Pessoa com Transtorno do Espectro Autista, foi instituída pela Lei 13.977/2020 e incorporada à Lei 12.764. Ela facilita identificação e acesso a atendimento prioritário. Consulte o órgão responsável em seu estado ou município para emissão."], ["Orientação", "Para dificuldades na escola, procure a direção e a rede de ensino. Para avaliação de saúde, comece pela UBS. Em caso de negativa de direitos, busque os canais públicos competentes."]], "sources": [{"label": "Lei 12.764/2012 — texto atualizado", "url": "https://www.planalto.gov.br/ccivil_03/_ato2011-2014/2012/lei/l12764.htm?sck=direto"}, {"label": "Lei 10.048/2000 — prioridade", "url": "https://www.planalto.gov.br/ccivil_03/leis/l10048.htm"}, {"label": "Lei Brasileira de Inclusão — Lei 13.146/2015", "url": "https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2015/lei/l13146.htm"}], "published": true}, {"id": "bpc", "cat": "direitos", "title": "BPC / LOAS", "description": "Benefício assistencial, requisitos gerais e como solicitar.", "body": [["O que é?", "O Benefício de Prestação Continuada garante um salário mínimo mensal à pessoa com deficiência ou pessoa idosa com 65 anos ou mais que cumpra os requisitos legais de baixa renda. Não é aposentadoria e não exige contribuição prévia ao INSS."], ["Requisitos gerais", "Para pessoa com deficiência, são analisados os impedimentos de longo prazo e a situação socioeconômica. A referência de renda familiar por pessoa é de até um quarto do salário mínimo, observadas as regras de composição e deduções aplicáveis. É preciso manter o Cadastro Único atualizado e atender às exigências administrativas vigentes."], ["Como solicitar", "Procure o CRAS para orientação e atualização do CadÚnico. Faça o pedido gratuitamente pelo Meu INSS ou telefone 135. A análise do INSS inclui avaliação da deficiência e da situação social, conforme as regras em vigor. Acompanhe as notificações oficiais e apresente os documentos solicitados."], ["Atenção", "Ter uma deficiência ou diagnóstico não garante a aprovação do BPC. Consulte os canais oficiais para confirmar critérios de renda, cadastro, avaliações e eventuais recursos; não pague intermediários que prometam concessão."]], "sources": [{"label": "Lei 8.742/1993 — LOAS, art. 20", "url": "https://www.planalto.gov.br/ccivil_03/leis/l8742compilado.htm"}, {"label": "Gov.br — Solicitar BPC", "url": "https://www.gov.br/pt-br/servicos/solicitar-beneficio-assistencial-a-pessoa-com-deficiencia"}, {"label": "MDS — Dúvidas frequentes", "url": "https://www.gov.br/mds/pt-br/acoes-e-programas/beneficio-de-prestacao-continuada-bpc/duvidas-frequentes"}], "published": true}, {"id": "cotas", "cat": "direitos", "title": "Cotas e inclusão no trabalho", "description": "Reserva de vagas, adaptações e igualdade de oportunidades no emprego.", "body": [["O que estabelece a lei?", "O artigo 93 da Lei 8.213/1991 determina que empresas com 100 ou mais empregados preencham parte de seus cargos com pessoas com deficiência habilitadas ou beneficiários reabilitados da Previdência Social."], ["Percentuais", "De 100 a 200 empregados: 2%; de 201 a 500: 3%; de 501 a 1.000: 4%; acima de 1.000: 5%. Trata-se de regra para empresas abrangidas pela lei, não de uma garantia de contratação individual."], ["Acessibilidade no emprego", "A inclusão envolve seleção acessível, adaptações razoáveis, recursos de comunicação, equipamentos adequados e oportunidades de progressão. A pessoa não deve ser excluída de tarefas ou promoções por suposições sobre sua deficiência."], ["Onde procurar", "Consulte serviços públicos de emprego e vagas divulgadas por empresas. Em concursos públicos, verifique a legislação e o edital específico, pois as regras de reserva são distintas. Em caso de discriminação, procure canais oficiais de orientação e denúncia."]], "sources": [{"label": "Lei 8.213/1991 — art. 93", "url": "https://www.planalto.gov.br/ccivil_03/leis/l8213compilado.htm"}, {"label": "Lei Brasileira de Inclusão — Lei 13.146/2015", "url": "https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2015/lei/l13146.htm"}], "published": true}, {"id": "digital", "cat": "acessibilidade", "title": "Acessibilidade digital", "description": "Como tornar sites, documentos e mídias utilizáveis por mais pessoas.", "body": [["O que é?", "A acessibilidade web permite que pessoas com diferentes capacidades percebam, operem e compreendam conteúdos digitais. As diretrizes WCAG do W3C organizam requisitos em quatro princípios: perceptível, operável, compreensível e robusto."], ["Design e conteúdo", "Use contraste suficiente, títulos organizados, linguagem clara, descrições de imagens e legendas em vídeos. Permita ampliar o texto sem perder conteúdo. Não dependa exclusivamente de cores, ícones ou sons para transmitir informações."], ["Navegação e formulários", "Todas as ações essenciais devem funcionar com teclado e foco visível. Campos de formulário precisam de rótulos e mensagens de erro compreensíveis. Utilize HTML semântico e teste com leitores de tela. Evite animações que não possam ser interrompidas."], ["Como avaliar", "Combine testes automatizados com inspeção manual, navegação por teclado e testes com pessoas com deficiência. Um botão de acessibilidade ou um bom resultado automatizado não prova conformidade completa com as WCAG."]], "sources": [{"label": "W3C — Introdução à acessibilidade web", "url": "https://www.w3.org/WAI/fundamentals/accessibility-intro/pt-BR"}, {"label": "W3C — Princípios de acessibilidade", "url": "https://www.w3.org/WAI/fundamentals/accessibility-principles/"}, {"label": "Governo federal — Cartilha de acessibilidade gov.br", "url": "https://www.gov.br/gestaodeconteudo/pt-br/manuais-e-tutoriais/diretrizes-para-edicao-de-conteudo/cartilha-de-acessibilidade-gov.br"}], "published": true}, {"id": "inclusao", "cat": "acessibilidade", "title": "Convivência e inclusão no cotidiano", "description": "Respeito à autonomia, comunicação e eliminação de barreiras atitudinais.", "body": [["O que é capacitismo?", "São preconceitos, atitudes ou práticas que inferiorizam pessoas com deficiência ou presumem incapacidade com base na deficiência. Pode aparecer em exclusão de atividades, infantilização, falta de acesso ou decisões tomadas sem ouvir a própria pessoa."], ["Como oferecer ajuda", "Pergunte primeiro se a ajuda é desejada e como deve ser prestada. Aceite um não. Fale diretamente com a pessoa, mesmo quando há acompanhante. Não toque em equipamentos ou no corpo de alguém sem consentimento."], ["Torne ambientes inclusivos", "Planeje rotas acessíveis, disponibilize comunicação em diferentes formatos e permita ajustes individuais. Em reuniões, ofereça materiais antecipados e alternativas de participação. Respeite pausas, preferências sensoriais e diferentes ritmos."], ["Respeite a privacidade", "Não solicite informações íntimas ou diagnósticos para satisfazer curiosidade. Não divulgue condições de saúde sem autorização. Escute as pessoas com deficiência ao planejar mudanças que afetem suas vidas."]], "sources": [{"label": "MDHC — Barreiras e acessibilidade no cotidiano", "url": "https://www.gov.br/mdh/pt-br/assuntos/noticias/2026/defeso-eleitoral/agosto/acessibilidade-e-direito-entenda-as-barreiras-que-afetam-o-cotidiano-das-pessoas-com-deficiencia"}, {"label": "MDHC — Guia Prático de Direitos de Acessibilidade", "url": "https://www.gov.br/mdh/pt-br/navegue-por-temas/pessoa-com-deficiencia/publicacoes/guia-pratico-de-direitos-de-acessibilidade"}, {"label": "Lei Brasileira de Inclusão — Lei 13.146/2015", "url": "https://www.planalto.gov.br/ccivil_03/_ato2015-2018/2015/lei/l13146.htm"}], "published": true}];
```

**Linha 90 — Estado do catálogo, permissões e edição.**

```js
let articles=[];let admin=false,live=false,loadSeq=0,editing=null;
```

**Linha 91 — Normaliza registros recebidos para uso na interface.**

```js
function convert(a){return {...a,desc:a.description,body:Array.isArray(a.body)?a.body.filter(x=>Array.isArray(x)&&typeof x[0]==='string'&&typeof x[1]==='string'):[],sources:Array.isArray(a.sources)?a.sources:[]}}
```

**Linha 92 — Preferências do perfil.**

```js
let preferredTopic='all',displayName='';
```

**Linha 93 — Normaliza texto para busca sem acentos.**

```js
let selected='all';const norm=s=>s.normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase();
```

**Linha 94 — Filtra artigos publicados e constrói cartões.**

```js
function render(){const terms=norm($('search').value.trim()).split(/\s+/).filter(Boolean);const shown=articles.filter(a=>a.published&&(selected==='all'||a.cat===selected)&&terms.every(t=>norm([a.title,a.desc,labels[a.cat],...a.body.flat()].join(' ')).includes(t)));if(preferredTopic!=='all'&&selected==='all'&&!terms.length)shown.sort((a,b)=>Number(b.cat===preferredTopic)-Number(a.cat===preferredTopic));$('articleGrid').replaceChildren();for(const a of shown){const el=document.createElement('article');el.className='article-card';const tag=document.createElement('span');tag.className='tag';tag.textContent=labels[a.cat];const h=document.createElement('h3');h.textContent=a.title;const p=document.createElement('p');p.textContent=a.desc;const b=document.createElement('button');b.type='button';b.className='read';b.innerHTML='Ler conteúdo '+icon('arrow');b.setAttribute('aria-label','Ler: '+a.title);b.onclick=()=>openArticle(a);el.append(tag,h,p,b);$('articleGrid').append(el)}$('empty').hidden=shown.length!==0;$('contentTitle').textContent=displayName?'Conteúdos para '+displayName:'Conteúdos para você';$('resultCount').textContent=shown.length===1?'1 conteúdo':shown.length+' conteúdos';$('clearSearch').hidden=!$('search').value;document.querySelectorAll('[data-filter]').forEach(b=>b.setAttribute('aria-pressed',String(b.dataset.filter===selected)))}
```

**Linha 95 — Aplica categoria e navega até resultados.**

```js
function filter(val,go=false){selected=val;render();if(go){$('contentTitle').focus({preventScroll:true});$('conteudos').scrollIntoView({block:'start'})}}
```

**Linha 96 — Atualiza busca e trata Enter.**

```js
$('search').addEventListener('input',()=>{selected='all';render()});$('search').addEventListener('keydown',e=>{if(e.key==='Enter'){e.preventDefault();$('contentTitle').focus({preventScroll:true});$('conteudos').scrollIntoView({block:'start'})}});$('clearSearch').onclick=()=>{$('search').value='';render();$('search').focus()};
```

**Linha 97 — Conecta botões de filtro.**

```js
document.querySelectorAll('[data-filter]').forEach(b=>b.addEventListener('click',()=>filter(b.dataset.filter,b.classList.contains('category'))));
```

**Linha 98 — Atualiza navegação e filtro ativo.**

```js
document.querySelectorAll('.side-nav a').forEach(a=>a.addEventListener('click',()=>{document.querySelectorAll('.side-nav a').forEach(x=>x.removeAttribute('aria-current'));a.setAttribute('aria-current','page');if(a.dataset.navFilter){$('search').value='';filter(a.dataset.navFilter)}}));
```

**Linha 99 — Aceita apenas URLs HTTP ou HTTPS.**

```js
function safeUrl(url){try{const u=new URL(url);return ['https:','http:'].includes(u.protocol)?u.href:null}catch{return null}}
```

**Linha 100 — Constrói conteúdo do artigo e fontes.**

```js
function openArticle(a){$('articleTag').textContent=labels[a.cat];$('articleTitle').textContent=a.title;const body=$('articleBody');body.replaceChildren();for(const [title,txt] of a.body){const h=document.createElement('h3');h.textContent=title;const p=document.createElement('p');p.textContent=txt;body.append(h,p)}const h=document.createElement('h3');h.textContent='Fontes e leitura complementar';const ul=document.createElement('ul');for(const s of a.sources){if(!s||typeof s.label!=='string')continue;const url=safeUrl(s.url);if(!url)continue;const li=document.createElement('li'),link=document.createElement('a');link.href=url;link.target='_blank';link.rel='noopener noreferrer';link.textContent=s.label+' (abre em nova aba)';li.append(link);ul.append(li)}body.append(h,ul);$('articleDialog').showModal()}
```

**Linha 101 — Conecta botões de fechar e renderiza catálogo.**

```js
document.querySelectorAll('[data-close]').forEach(b=>b.onclick=()=>$(b.dataset.close).close());render();
```

**Linha 102 — Comentário original.**

```js
// Supabase Auth: chave publicável, nunca a senha do banco ou service_role.
```

**Linha 103 — Endereço público da API do projeto.**

```js
const SUPABASE_URL='https://quehuhnprveobgefydgp.supabase.co';
```

**Linha 104 — Chave publicável; não é chave administrativa.**

```js
const SUPABASE_KEY='SUA_CHAVE_PUBLICAVEL';
```

**Linha 105 — Estado do cliente, sessão e autenticação.**

```js
let db=null,session=null,mode='login',busy=false,recovering=false,profileUid=null;
```

**Linha 106 — Lê parâmetros do fragmento da URL.**

```js
const initialAuthHash=new URLSearchParams(location.hash.slice(1));
```

**Linha 107 — Lê parâmetros da consulta da URL.**

```js
const initialAuthQuery=new URLSearchParams(location.search);
```

**Linha 108 — Nome da chave de recuperação temporária.**

```js
const recoveryStorageKey='wpcd-recovery-session';
```

**Linha 109 — Consulta recuperação armazenada.**

```js
function rememberedRecovery(){try{return sessionStorage.getItem(recoveryStorageKey)}catch{return null}}
```

**Linha 110 — Salva ou remove marcador de recuperação.**

```js
function rememberRecovery(uid){try{if(uid)sessionStorage.setItem(recoveryStorageKey,uid);else sessionStorage.removeItem(recoveryStorageKey)}catch{}}
```

**Linha 111 — Aplica preferências da conta autenticada.**

```js
function applyProfile(s){const uid=s?.user?.id||null;if(uid===profileUid)return;profileUid=uid;const p=s?.user?.user_metadata?.wpcd_preferences||{};displayName=typeof p.name==='string'?p.name.slice(0,60):'';preferredTopic=Object.hasOwn(labels,p.topic)?p.topic:'all';if(uid){if(['dark','light'].includes(p.theme)){theme=p.theme;storage.set('wpcd-theme',theme);applyTheme()}if(Number.isInteger(p.font)&&p.font>=100&&p.font<=150)font(p.font)}else{displayName='';preferredTopic='all'}fillPreferences();render()}
```

**Linha 112 — Preenche formulário de preferências.**

```js
function fillPreferences(){$('displayName').value=displayName;$('prefTheme').value=theme;$('prefFont').value=String(fontSize);$('prefTopic').value=preferredTopic}
```

**Linha 113 — Atualiza interface conforme sessão e recuperação.**

```js
function paintAuth(){const s=session;$('authDialog').dataset.recovery=String(recovering);$('accountLabel').textContent=recovering?'Redefinir senha':s?'Minha conta':'Entrar';$('authGuest').hidden=!!s||recovering;$('authUser').hidden=!s||recovering;$('recoveryForm').hidden=!recovering;$('authTitle').textContent=recovering?'Redefinir senha':s?'Minha conta':mode==='forgot'?'Recuperar senha':'Acesse sua conta';$('userEmail').textContent=s?.user?.email||''}
```

**Linha 114 — Abre formulário de nova senha.**

```js
function openRecovery(){recovering=true;rememberRecovery(session?.user?.id);paintAuth();status('Escolha uma nova senha.');if(!$('authDialog').open)$('authDialog').showModal();$('newPassword').focus()}
```

**Linha 115 — Limpa estado e campos de recuperação.**

```js
function clearRecovery(){recovering=false;rememberRecovery(null);$('newPassword').value='';$('confirmPassword').value='';paintAuth()}
```

**Linha 117 — Exibe mensagem de autenticação.**

```js
function status(message='',error=false){$('authStatus').textContent=message;$('authStatus').dataset.error=String(error)}
```

**Linha 118 — Sincroniza sessão e invalida permissões antigas.**

```js
function syncAuth(s){session=s;if(!s&&recovering)clearRecovery();applyProfile(s);paintAuth();if(s)$('password').value='';admin=false;$('adminOpen').hidden=true;$('manageAdmins').hidden=true;if(!s){if($('adminDialog').open)$('adminDialog').close();if($('manageAdminsDialog').open)$('manageAdminsDialog').close();$('adminMembers').replaceChildren();$('promoteUid').value=''}scheduleLoad()}
```

**Linha 119 — Alterna login, cadastro e recuperação.**

```js
function setMode(m){mode=m;const forgot=m==='forgot';$('loginTab').setAttribute('aria-pressed',String(m==='login'));$('signupTab').setAttribute('aria-pressed',String(m==='signup'));$('authSubmit').textContent=forgot?'Enviar link de recuperação':m==='login'?'Entrar':'Criar conta';$('passwordField').hidden=forgot;$('password').disabled=forgot;$('password').required=!forgot;if(m==='signup')$('password').minLength=8;else $('password').removeAttribute('minlength');$('passwordHelp').textContent=m==='signup'?'No mínimo 8 caracteres.':'Informe sua senha. Novas senhas devem ter no mínimo 8 caracteres.';$('password').autocomplete=m==='signup'?'new-password':'current-password';$('forgotPassword').textContent=forgot?'Voltar ao login':'Esqueci minha senha';paintAuth();status(forgot?'Informe o e-mail associado à sua conta.':'')}
```

**Linha 120 — Desabilita controles durante requisição.**

```js
function setBusy(v){busy=v;for(const id of ['authSubmit','loginTab','signupTab','logout','forgotPassword','savePreferences','resetSubmit','cancelRecovery'])$(id).disabled=v}
```

**Linha 121 — Traduz erros da autenticação.**

```js
function authError(e){const message=String(e?.message||'').toLowerCase();if(e?.code==='over_email_send_rate_limit'||message.includes('rate limit'))return 'Limite de envio atingido. Aguarde antes de tentar novamente.';if(e?.code==='invalid_credentials'||message.includes('invalid login'))return 'E-mail ou senha incorretos.';if(e?.code==='email_not_confirmed'||message.includes('email not confirmed'))return 'Confirme seu e-mail antes de entrar.';if(e?.code==='weak_password')return 'Escolha uma senha mais forte.';if(message.includes('fetch'))return 'Não foi possível conectar. Verifique sua internet.';return 'Não foi possível concluir. Confira os dados e tente novamente.'}
```

**Linha 122 — Conecta controles da janela de conta.**

```js
$('account').onclick=()=>{if(session&&!recovering)fillPreferences();status(db?(recovering?'Escolha uma nova senha.':''):'Autenticação indisponível. Verifique a conexão e recarregue.',!db);if(!$('authDialog').open)$('authDialog').showModal()};$('loginTab').onclick=()=>setMode('login');$('signupTab').onclick=()=>setMode('signup');$('forgotPassword').onclick=()=>setMode(mode==='forgot'?'login':'forgot');
```

**Linha 123 — Valida preferências e salva metadados via updateUser.**

```js
$('preferencesForm').onsubmit=async e=>{e.preventDefault();if(!db||!session||busy||recovering)return;const uid=session.user.id;const p={name:$('displayName').value.trim().slice(0,60),theme:$('prefTheme').value,font:Number($('prefFont').value),topic:$('prefTopic').value};if(!['dark','light'].includes(p.theme)||!Number.isInteger(p.font)||p.font<100||p.font>150||!(p.topic==='all'||Object.hasOwn(labels,p.topic)))return;setBusy(true);status('Salvando preferências...');try{const{error}=await db.auth.updateUser({data:{wpcd_preferences:p}});if(error)throw error;if(session?.user?.id!==uid)return;displayName=p.name;preferredTopic=p.topic;theme=p.theme;storage.set('wpcd-theme',theme);applyTheme();font(p.font);fillPreferences();render();status('Preferências salvas na sua conta.')}catch(e){status(authError(e),true)}finally{setBusy(false)}};
```

**Linha 124 — Valida confirmação e altera senha via Supabase Auth.**

```js
$('recoveryForm').onsubmit=async e=>{e.preventDefault();if(!db||!session||!recovering||busy)return;const p=$('newPassword').value;if(Array.from(p).length<8){status('A nova senha deve ter no mínimo 8 caracteres.',true);return}if(p!==$('confirmPassword').value){status('As senhas não coincidem.',true);$('confirmPassword').focus();return}setBusy(true);status('Alterando senha...');try{const{error}=await db.auth.updateUser({password:p});if(error)throw error;clearRecovery();setMode('login');status('Senha alterada com sucesso. Sua conta está conectada.')}catch(e){status(authError(e),true)}finally{setBusy(false)}};
```

**Linha 125 — Cancela recuperação e encerra sessão.**

```js
$('cancelRecovery').onclick=async()=>{if(!db||busy)return;setBusy(true);try{const{error}=await db.auth.signOut();if(error)throw error;clearRecovery();syncAuth(null);setMode('login');status('Recuperação cancelada.')}catch(e){status(authError(e),true)}finally{setBusy(false)}};
```

**Linha 127 — Processa login, cadastro ou solicitação de recuperação.**

```js
$('authForm').onsubmit=async e=>{e.preventDefault();if(busy)return;if(!db){status('Serviço de autenticação indisponível.',true);return}const credentials={email:$('email').value.trim(),password:$('password').value};setBusy(true);status(mode==='forgot'?'Solicitando recuperação...':mode==='login'?'Entrando...':'Criando conta...');try{if(mode==='forgot'){const {error}=await db.auth.resetPasswordForEmail(credentials.email,{redirectTo:location.origin+location.pathname});if(error)throw error;status('Se o endereço estiver cadastrado, você receberá um link para redefinir a senha. Confira também o spam.')}else if(mode==='signup'){if(Array.from(credentials.password).length<8){status('A senha deve ter no mínimo 8 caracteres.',true);return}const {data,error}=await db.auth.signUp({...credentials,options:{emailRedirectTo:location.origin+location.pathname}});if(error)throw error;syncAuth(data.session);$('password').value='';status(data.session?'Conta criada.':'Se o cadastro puder ser concluído, confira sua caixa de e-mail.')}else{const {data,error}=await db.auth.signInWithPassword(credentials);if(error)throw error;syncAuth(data.session);status('Login realizado!')}}catch(error){status(authError(error),true)}finally{setBusy(false)}};
```

**Linha 128 — Encerra sessão com signOut.**

```js
$('logout').onclick=async()=>{if(!db||busy)return;setBusy(true);try{const{error}=await db.auth.signOut();if(error)throw error;syncAuth(null);setMode('login');status('Sessão encerrada.')}catch(error){status(authError(error),true)}finally{setBusy(false)}};
```

**Linha 129 — Limpa campos de senha ao fechar janela.**

```js
$('authDialog').addEventListener('close',()=>{$('password').value='';$('newPassword').value='';$('confirmPassword').value=''});
```

**Linha 130 — Identificador do temporizador de carregamento.**

```js
let loadTimer;
```

**Linha 131 — Agenda consulta sem acumular temporizadores.**

```js
function scheduleLoad(){clearTimeout(loadTimer);loadTimer=setTimeout(loadCatalog,0)}
```

**Linha 132 — Consulta permissão e artigos; descarta respostas antigas e usa catálogo local em falha.**

```js
async function loadCatalog(){const seq=++loadSeq;const uid=session?.user?.id;let allowed=false;live=false;try{if(!db)throw Error('offline');if(uid){const r=await db.from('wpcd_admins').select('user_id').eq('user_id',uid).maybeSingle();allowed=!r.error&&!!r.data}const {data,error}=await db.from('wpcd_articles').select('*').order('title');if(seq!==loadSeq||uid!==session?.user?.id)return;if(error)throw error;admin=allowed;live=true;articles=data.map(convert);$('catalogStatus').textContent='';$('catalogStatus').hidden=true;$('adminOpen').hidden=!admin;$('manageAdmins').hidden=!admin;if(!admin&&$('manageAdminsDialog').open){$('manageAdminsDialog').close();$('adminMembers').replaceChildren()}render();if($('adminDialog').open&&admin)renderAdmin();}catch(error){if(seq!==loadSeq||uid!==session?.user?.id)return;admin=false;live=false;$('adminOpen').hidden=true;$('manageAdmins').hidden=true;if($('manageAdminsDialog').open)$('manageAdminsDialog').close();$('adminMembers').replaceChildren();if($('adminDialog').open)$('adminDialog').close();articles=seed.map(convert);$('catalogStatus').hidden=false;$('catalogStatus').textContent='Catálogo local de prévia — banco indisponível ou ainda não configurado. Estes artigos não refletem alterações na nuvem.';render()}}
```

**Linha 133 — Comentário original.**

```js
// The public catalogue always filters drafts, even when the current user is an admin.
```

**Linha 134 — Exibe mensagem administrativa.**

```js
function adminMessage(s){$('adminStatus').textContent=s}
```

**Linha 135 — Monta lista de artigos com ações editar e excluir.**

```js
function renderAdmin(){const list=$('adminList');list.replaceChildren();for(const a of articles){const row=document.createElement('div');row.className='admin-item';const label=document.createElement('div');const strong=document.createElement('strong');strong.textContent=a.title;const small=document.createElement('div');small.className='tag';small.textContent=a.published?'Publicado':'Rascunho';label.append(strong,small);const actions=document.createElement('div');actions.className='admin-actions';for(const [t,fn] of [['Editar',()=>edit(a)],['Excluir',()=>removeArticle(a)]]){const b=document.createElement('button');b.type='button';b.className='btn';b.textContent=t;b.onclick=fn;actions.append(b)}row.append(label,actions);list.append(row)}}
```

**Linha 136 — Preenche seletor de categorias.**

```js
for(const [k,v] of Object.entries(labels)){const o=document.createElement('option');o.value=k;o.textContent=v;$('editCat').append(o)}
```

**Linha 137 — Preenche editor com artigo existente ou vazio.**

```js
function edit(a){editing=a?.id||null;$('editorTitle').textContent=a?'Editar conteúdo':'Novo conteúdo';$('editTitle').value=a?.title||'';$('editCat').value=a?.cat||'fisica';$('editDesc').value=a?.desc||'';$('editBody').value=a?.body.map(([t,p])=>'## '+t+'\n'+p).join('\n\n')||'';$('editSources').value=a?.sources.map(s=>s.label+' | '+s.url).join('\n')||'';$('editPublished').checked=a?a.published:true;editorMessage('');$('editor').hidden=false;$('editorTitle').focus();$('editor').scrollIntoView({block:'start'})}
```

**Linha 138 — Conecta abertura e cancelamento do editor.**

```js
$('adminOpen').onclick=()=>{if(!admin||!live)return;$('authDialog').close();$('editor').hidden=true;adminMessage('');renderAdmin();$('adminDialog').showModal()};$('newArticle').onclick=()=>edit(null);$('cancelEdit').onclick=()=>{$('editor').hidden=true;$('newArticle').focus()};
```

**Linha 139 — Comentário original.**

```js
// Gerenciamento de administradores: nenhuma escrita direta na tabela de permissões.
```

**Linha 140 — Expressão regular para validar formato UUID.**

```js
const uuidPattern=/^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
```

**Linha 141 — Estado de paginação e requisições de usuários.**

```js
let memberBusy=false,memberRequest=0,memberOffset=0,memberTerm='',memberHasNext=false;
```

**Linha 142 — Exibe mensagem de gestão de usuários.**

```js
function memberMessage(message,error=false){$('memberStatus').textContent=message;$('memberStatus').dataset.error=String(error)}
```

**Linha 143 — Traduz erros das funções RPC.**

```js
function memberError(error){if(['PGRST202','42883'].includes(error?.code))return 'Gerenciamento ainda não configurado. Execute admin-management.sql no SQL Editor do Supabase.';if(error?.code==='42501')return 'Você não possui permissão para esta operação.';if(error?.code==='P0002')return 'Conta ou administrador não encontrado. Confira o ID.';if(error?.code==='23514')return 'Não é permitido remover sua própria permissão.';return 'Não foi possível concluir. Tente novamente.'}
```

**Linha 144 — Controla disponibilidade dos botões.**

```js
function memberControls(value){memberBusy=value;$('promoteSubmit').disabled=value;$('refreshAdmins').disabled=value;$('promoteUid').disabled=value;$('memberSearchSubmit').disabled=value;$('memberSearch').disabled=value;$('membersPrev').disabled=value||memberOffset===0;$('membersNext').disabled=value||!memberHasNext;for(const b of $('adminMembers').querySelectorAll('button'))b.disabled=value}
```

**Linha 145 — Inicia consulta paginada de usuários.**

```js
async function listMembers(message=''){
```

**Linha 146 — Exige sessão, cliente e permissão na interface.**

```js
  if(!db||!session||!admin||recovering)return;
```

**Linha 147 — Registra usuário e sequência para detectar respostas obsoletas.**

```js
  const uid=session.user.id,seq=++memberRequest;
```

**Linha 148 — Limpa lista e indica carregamento.**

```js
  memberHasNext=false;memberControls(true);memberMessage('Carregando usuários...');$('adminMembers').replaceChildren();$('membersPage').textContent='';
```

**Linha 149 — Inicia tratamento de erros.**

```js
  try{
```

**Linha 150 — Chama função SQL wpcd_list_users via RPC.**

```js
    const{data,error}=await db.rpc('wpcd_list_users',{search_term:memberTerm,page_offset:memberOffset});
```

**Linha 151 — Ignora resposta se contexto mudou.**

```js
    if(seq!==memberRequest||session?.user?.id!==uid||!$('manageAdminsDialog').open)return;
```

**Linha 152 — Propaga erro retornado pelo banco.**

```js
    if(error)throw error;
```

**Linha 153 — Detecta existência de próxima página.**

```js
    const result=data||[];memberHasNext=result.length>25;
```

**Linha 154 — Exibe até 25 registros.**

```js
    for(const a of result.slice(0,25)){
```

**Linha 155 — Cria linha do usuário.**

```js
      const row=document.createElement('div');row.className='admin-item';
```

**Linha 156 — Cria contêiner de informações.**

```js
      const info=document.createElement('div');info.className='member-info';
```

**Linha 157 — Exibe e-mail como texto.**

```js
      const name=document.createElement('strong');name.textContent=a.email||'Conta sem e-mail';
```

**Linha 158 — Exibe UID como texto.**

```js
      const id=document.createElement('small');id.textContent='UID: '+a.user_id;
```

**Linha 159 — Identifica papel do usuário.**

```js
      const role=document.createElement('span');role.className='tag';role.textContent=a.user_id===uid?'Administrador · Você':a.is_admin?'Administrador':'Usuário comum';
```

**Linha 160 — Agrupa informações.**

```js
      info.append(name,id,role);row.append(info);
```

**Linha 161 — Cria área de ações.**

```js
      const actions=document.createElement('div');actions.className='admin-actions';
```

**Linha 162 — Cria botão de copiar UID.**

```js
      const copy=document.createElement('button');copy.type='button';copy.className='btn';copy.textContent='Copiar UID';
```

**Linha 163 — Copia UID ou seleciona campo como alternativa.**

```js
      copy.onclick=async()=>{try{await navigator.clipboard.writeText(a.user_id);memberMessage('UID copiado.')}catch{$('promoteUid').value=a.user_id;$('promoteUid').focus();$('promoteUid').select();memberMessage('UID selecionado. Use Ctrl+C para copiar.')}};
```

**Linha 164 — Adiciona botão à linha.**

```js
      actions.append(copy);
```

**Linha 165 — Não oferece alteração da própria permissão.**

```js
      if(a.user_id!==uid){
```

**Linha 166 — Cria botão de alteração de papel.**

```js
        const button=document.createElement('button');button.type='button';button.className=a.is_admin?'btn':'btn primary';
```

**Linha 167 — Define rótulo conforme papel atual.**

```js
        button.textContent=a.is_admin?'Remover admin':'Tornar admin';
```

**Linha 168 — Conecta ação de promoção ou remoção.**

```js
        button.onclick=()=>changeMember(a.user_id,!a.is_admin,a.email||a.user_id);
```

**Linha 169 — Adiciona ação.**

```js
        actions.append(button);
```

**Linha 170 — Fecha ou delimita a estrutura correspondente.**

```js
      }
```

**Linha 171 — Insere linha na lista.**

```js
      row.append(actions);$('adminMembers').append(row);
```

**Linha 172 — Fecha ou delimita a estrutura correspondente.**

```js
    }
```

**Linha 173 — Mostra número da página.**

```js
    $('membersPage').textContent='Página '+(Math.floor(memberOffset/25)+1);
```

**Linha 174 — Exibe resultado da consulta.**

```js
    memberMessage(message||(!result.length?'Nenhum usuário encontrado.':''));
```

**Linha 175 — Trata falha se a requisição ainda for atual.**

```js
  }catch(e){if(seq===memberRequest&&session?.user?.id===uid)memberMessage(memberError(e),true)}
```

**Linha 176 — Reabilita controles.**

```js
  finally{if(seq===memberRequest)memberControls(false)}
```

**Linha 177 — Fecha ou delimita a estrutura correspondente.**

```js
}
```

**Linha 178 — Valida UID, confirma ação e chama RPC wpcd_set_admin.**

```js
async function changeMember(target,grant,label=target){if(memberBusy||!db||!session||!admin||recovering)return;if(!uuidPattern.test(target)){memberMessage('Informe um ID válido.',true);return}if(!confirm(grant?'Conceder acesso administrativo completo à conta '+label+'?':'Remover as permissões administrativas de '+label+'?'))return;const uid=session.user.id;memberControls(true);memberMessage('Atualizando permissões...');try{const{error}=await db.rpc('wpcd_set_admin',{target_user:target,make_admin:grant});if(error)throw error;if(session?.user?.id!==uid||!$('manageAdminsDialog').open)return;if(grant)$('promoteUid').value='';await listMembers(grant?'Administrador adicionado.':'Permissão removida. A conta não foi excluída.')}catch(e){if(session?.user?.id===uid)memberMessage(memberError(e),true)}finally{memberControls(false)}}
```

**Linha 179 — Abre gestão administrativa.**

```js
$('manageAdmins').onclick=()=>{if(!admin||recovering||!session)return;$('authDialog').close();$('manageAdminsDialog').showModal();listMembers()};
```

**Linha 180 — Atualiza lista.**

```js
$('refreshAdmins').onclick=()=>listMembers();
```

**Linha 181 — Busca usuários e reinicia paginação.**

```js
$('memberSearchForm').onsubmit=e=>{e.preventDefault();if(memberBusy)return;memberTerm=$('memberSearch').value.trim();memberOffset=0;listMembers()};
```

**Linha 182 — Volta uma página.**

```js
$('membersPrev').onclick=()=>{if(memberBusy||memberOffset===0)return;memberOffset=Math.max(0,memberOffset-25);listMembers()};
```

**Linha 183 — Avança uma página.**

```js
$('membersNext').onclick=()=>{if(memberBusy||!memberHasNext)return;memberOffset+=25;listMembers()};
```

**Linha 184 — Promove usuário informado.**

```js
$('promoteForm').onsubmit=e=>{e.preventDefault();changeMember($('promoteUid').value.trim(),true)};
```

**Linha 185 — Limpa estado ao fechar janela.**

```js
$('manageAdminsDialog').addEventListener('close',()=>{memberRequest++;memberOffset=0;memberTerm='';memberHasNext=false;$('memberSearch').value='';$('membersPage').textContent='';memberControls(false);$('adminMembers').replaceChildren();$('promoteUid').value='';memberMessage('')});
```

**Linha 186 — Evita gravações simultâneas.**

```js
let saving=false;
```

**Linha 187 — Exibe mensagem do editor.**

```js
function editorMessage(message='',error=false){$('editorStatus').textContent=message;$('editorStatus').dataset.error=String(error)}
```

**Linha 188 — Exibe erro e focaliza campo inválido.**

```js
function editorInvalid(id,message){editorMessage(message,true);$(id).focus()}
```

**Linha 189 — Converte texto em seções de artigo.**

```js
function parseArticleBody(raw){
```

**Linha 190 — Inicializa seção padrão.**

```js
  const body=[];let heading='Informações gerais',lines=[];
```

**Linha 191 — Agrupa linhas em uma seção.**

```js
  function flush(){const text=lines.join('\n').trim();if(text)body.push([heading,text]);lines=[]}
```

**Linha 192 — Percorre linhas normalizadas.**

```js
  for(const line of raw.replace(/\r\n?/g,'\n').split('\n')){
```

**Linha 193 — Reconhece títulos iniciados por ##.**

```js
    const match=line.match(/^\s*##\s+(.+?)\s*$/);
```

**Linha 194 — Abre nova seção ou acumula texto.**

```js
    if(match){flush();heading=match[1].trim()}else lines.push(line)
```

**Linha 195 — Fecha ou delimita a estrutura correspondente.**

```js
  }
```

**Linha 196 — Finaliza e retorna seções.**

```js
  flush();return body
```

**Linha 197 — Fecha ou delimita a estrutura correspondente.**

```js
}
```

**Linha 198 — Converte referências em objetos.**

```js
function parseArticleSources(raw){
```

**Linha 199 — Remove linhas vazias e percorre fontes.**

```js
  return raw.split(/\r?\n/).map(x=>x.trim()).filter(Boolean).map(line=>{
```

**Linha 200 — Separa rótulo e endereço.**

```js
    const i=line.indexOf('|'),address=i<0?line:line.slice(i+1).trim();
```

**Linha 201 — Valida protocolo da URL.**

```js
    const url=safeUrl(address);if(!url)return null;
```

**Linha 202 — Retorna rótulo e URL.**

```js
    return {label:(i<0?'':line.slice(0,i).trim())||new URL(url).hostname,url}
```

**Linha 203 — Fecha ou delimita a estrutura correspondente.**

```js
  })
```

**Linha 204 — Fecha ou delimita a estrutura correspondente.**

```js
}
```

**Linha 205 — Processa envio do editor.**

```js
$('editor').onsubmit=async e=>{
```

**Linha 206 — Impede recarga e duplicação.**

```js
  e.preventDefault();if(saving)return;
```

**Linha 207 — Verifica estado de conexão e permissão.**

```js
  if(!db||!session||!admin||!live){editorMessage('Não foi possível confirmar sua permissão ou a conexão com o banco. Aguarde ou entre novamente.',true);return}
```

**Linha 208 — Lê campos do artigo.**

```js
  const title=$('editTitle').value.trim(),description=$('editDesc').value.trim(),cat=$('editCat').value;
```

**Linha 209 — Converte corpo e fontes.**

```js
  const body=parseArticleBody($('editBody').value),sources=parseArticleSources($('editSources').value);
```

**Linha 210 — Valida título.**

```js
  if(!title||title.length>180)return editorInvalid('editTitle','Informe um título de 1 a 180 caracteres.');
```

**Linha 211 — Valida categoria.**

```js
  if(!Object.hasOwn(labels,cat))return editorInvalid('editCat','Escolha uma categoria válida.');
```

**Linha 212 — Valida resumo.**

```js
  if(!description||description.length>500)return editorInvalid('editDesc','Informe um resumo de 1 a 500 caracteres.');
```

**Linha 213 — Exige conteúdo.**

```js
  if(!body.length)return editorInvalid('editBody','Escreva o texto do artigo. Não é necessário usar um formato especial.');
```

**Linha 214 — Exige fonte.**

```js
  if(!sources.length)return editorInvalid('editSources','Adicione pelo menos um link de referência.');
```

**Linha 215 — Rejeita fontes inválidas.**

```js
  if(sources.some(x=>!x))return editorInvalid('editSources','Existe uma fonte inválida. Use um endereço completo começando com http:// ou https://, um por linha.');
```

**Linha 216 — Monta objeto enviado ao banco.**

```js
  const payload={title,description,cat,body,sources,published:$('editPublished').checked};
```

**Linha 217 — Captura contexto da edição.**

```js
  const uid=session.user.id,currentEditing=editing;
```

**Linha 218 — Bloqueia controles durante gravação.**

```js
  saving=true;$('saveArticle').disabled=true;$('cancelEdit').disabled=true;$('newArticle').disabled=true;$('saveArticle').textContent='Salvando...';editorMessage('Enviando ao banco de dados...');
```

**Linha 219 — Inicia tratamento de erros.**

```js
  try{
```

**Linha 220 — Escolhe UPDATE ou INSERT na tabela de artigos.**

```js
    const query=currentEditing?db.from('wpcd_articles').update(payload).eq('id',currentEditing):db.from('wpcd_articles').insert(payload);
```

**Linha 221 — Solicita confirmação do ID gravado.**

```js
    const {data,error}=await query.select('id').single();
```

**Linha 222 — Exige confirmação de sucesso.**

```js
    if(error||!data)throw error||Error('Banco não confirmou a gravação.');
```

**Linha 223 — Ignora resultado se usuário mudou.**

```js
    if(session?.user?.id!==uid)return;
```

**Linha 224 — Continuação do bloco anterior.**

```js
    $('editor').hidden=true;await loadCatalog();
```

**Linha 225 — Continuação do bloco anterior.**

```js
    adminMessage(payload.published?'Conteúdo salvo e publicado com sucesso.':'Rascunho salvo com sucesso. Edite-o para publicar.');
```

**Linha 226 — Continuação do bloco anterior.**

```js
    if($('adminDialog').open){$('adminStatus').scrollIntoView({block:'nearest'});$('newArticle').focus({preventScroll:true})}
```

**Linha 227 — Fecha ou delimita a estrutura correspondente.**

```js
  }catch(e){
```

**Linha 228 — Continuação do bloco anterior.**

```js
    const details=[e?.code,e?.message,e?.details].filter(Boolean).join(' — ');
```

**Linha 229 — Continuação do bloco anterior.**

```js
    editorMessage('Não foi possível salvar no Supabase: '+(details||'erro desconhecido')+'. Seus dados continuam no formulário.',true);
```

**Linha 230 — Fecha ou delimita a estrutura correspondente.**

```js
  }finally{saving=false;$('saveArticle').disabled=false;$('cancelEdit').disabled=false;$('newArticle').disabled=false;$('saveArticle').textContent='Salvar conteúdo'}
```

**Linha 231 — Fecha ou delimita a estrutura correspondente.**

```js
};
```

**Linha 232 — Exclui artigo após confirmação e atualiza catálogo.**

```js
async function removeArticle(a){if(!admin||!live||saving||!confirm('Excluir permanentemente “'+a.title+'”?'))return;saving=true;try{const {data,error}=await db.from('wpcd_articles').delete().eq('id',a.id).select('id').single();if(error||!data)throw error||Error('Sem confirmação');if(editing===a.id)$('editor').hidden=true;await loadCatalog();adminMessage('Conteúdo excluído.')}catch(e){adminMessage('Não foi possível excluir: '+(e?.message||'erro desconhecido'))}finally{saving=false}}
```

**Linha 233 — Inicializa cliente e observa eventos de autenticação.**

```js
try{if(window.supabase){db=window.supabase.createClient(SUPABASE_URL,SUPABASE_KEY);db.auth.onAuthStateChange((event,s)=>{syncAuth(s);if(s&&(event==='PASSWORD_RECOVERY'||(event==='INITIAL_SESSION'&&rememberedRecovery()===s.user.id)))openRecovery();else if(!s&&event==='INITIAL_SESSION'&&(initialAuthHash.has('error')||initialAuthQuery.has('error'))){rememberRecovery(null);setMode('forgot');status('O link é inválido ou expirou. Solicite um novo link de recuperação.',true);if(!$('authDialog').open)$('authDialog').showModal()}})}}catch{db=null}
```

**Linha 234 — Agenda carregamento inicial.**

```js
scheduleLoad();
```

**Linha 235 — Fecha ou delimita a estrutura correspondente.**

```html
</script>
```

**Linha 236 — Fecha ou delimita a estrutura correspondente.**

```html
</body>
```

**Linha 237 — Fecha ou delimita a estrutura correspondente.**

```html
</html>
```

