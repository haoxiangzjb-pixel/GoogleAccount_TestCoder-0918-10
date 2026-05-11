import { NgModule, Component, OnInit, Injectable } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

/**
 * Serviço para gerenciamento de dados
 */
@Injectable({
  providedIn: 'root'
})
export class DataService {
  private items: string[] = ['Item 1', 'Item 2', 'Item 3'];

  getItems(): string[] {
    return this.items;
  }

  addItem(item: string): void {
    this.items.push(item);
  }

  removeItem(index: number): void {
    this.items.splice(index, 1);
  }
}

/**
 * Componente de Listagem
 */
@Component({
  selector: 'app-list',
  template: `
    <div class="list-container">
      <h2>Lista de Itens</h2>
      <ul>
        <li *ngFor="let item of items; let i = index">
          {{ item }}
          <button (click)="remove(i)">Remover</button>
        </li>
      </ul>
      <p *ngIf="items.length === 0">Nenhum item disponível.</p>
    </div>
  `,
  styles: [`
    .list-container { padding: 20px; }
    li { margin: 5px 0; }
    button { margin-left: 10px; cursor: pointer; }
  `]
})
export class ListComponent implements OnInit {
  items: string[] = [];

  constructor(private dataService: DataService) {}

  ngOnInit(): void {
    this.items = this.dataService.getItems();
  }

  remove(index: number): void {
    this.dataService.removeItem(index);
    this.items = this.dataService.getItems();
  }
}

/**
 * Componente de Formulário
 */
@Component({
  selector: 'app-form',
  template: `
    <div class="form-container">
      <h2>Adicionar Item</h2>
      <input 
        type="text" 
        [(ngModel)]="newItem" 
        placeholder="Digite um novo item"
        (keyup.enter)="add()"
      />
      <button (click)="add()">Adicionar</button>
    </div>
  `,
  styles: [`
    .form-container { padding: 20px; }
    input { padding: 8px; margin-right: 10px; }
    button { padding: 8px 16px; cursor: pointer; }
  `]
})
export class FormComponent {
  newItem: string = '';

  constructor(private dataService: DataService) {}

  add(): void {
    if (this.newItem.trim()) {
      this.dataService.addItem(this.newItem.trim());
      this.newItem = '';
    }
  }
}

/**
 * Módulo Principal da Aplicação
 */
@NgModule({
  declarations: [
    ListComponent,
    FormComponent
  ],
  imports: [
    BrowserModule,
    CommonModule,
    FormsModule
  ],
  providers: [DataService],
  bootstrap: [ListComponent, FormComponent]
})
export class AppModule {}
