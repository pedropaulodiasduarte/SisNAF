import { Component, signal } from '@angular/core';
import { RouterLink, RouterLinkActive, RouterOutlet } from '@angular/router';

interface ItemNavegacao {
  readonly rotulo: string;
  readonly rota: string;
}

@Component({
  selector: 'app-root',
  imports: [RouterOutlet, RouterLink, RouterLinkActive],
  templateUrl: './app.html',
  styleUrl: './app.scss',
})
export class App {
  protected readonly titulo = signal('Sistema de Acompanhamento de NAFs (SISNAF)');
  protected readonly mensagemStatus = signal('');

  protected readonly itensNavegacao: readonly ItemNavegacao[] = [
    { rotulo: 'NAFs', rota: '/naf' },
    { rotulo: 'Processos Licitatórios', rota: '/processos-licitatorios' },
    { rotulo: 'Itens', rota: '/itens' },
    { rotulo: 'Fornecedores', rota: '/fornecedores' },
    { rotulo: 'Setores', rota: '/setores' },
    { rotulo: 'Usuários', rota: '/usuarios' },
  ];
}
