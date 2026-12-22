import { TestBed } from '@angular/core/testing';
import { provideRouter } from '@angular/router';
import { App } from './app';

describe('App', () => {
  beforeEach(async () => {
    await TestBed.configureTestingModule({
      imports: [App],
      providers: [provideRouter([])],
    }).compileComponents();
  });

  it('deve criar a aplicação raiz', () => {
    const fixture = TestBed.createComponent(App);
    expect(fixture.componentInstance).toBeTruthy();
  });

  it('deve renderizar estrutura semântica acessível (WCAG AA)', async () => {
    const fixture = TestBed.createComponent(App);
    await fixture.whenStable();
    const compiled = fixture.nativeElement as HTMLElement;

    expect(compiled.querySelector('a.skip-link')?.textContent?.trim()).toBe(
      'Pular para o conteúdo principal',
    );
    expect(compiled.querySelector('header')).not.toBeNull();
    expect(compiled.querySelector('nav[aria-label="Navegação principal"]')).not.toBeNull();
    expect(compiled.querySelector('main#conteudo-principal')).not.toBeNull();
    expect(compiled.querySelector('h1')?.textContent).toContain('SISNAF');
    expect(compiled.querySelector('[aria-live="polite"]')).not.toBeNull();
  });
});
