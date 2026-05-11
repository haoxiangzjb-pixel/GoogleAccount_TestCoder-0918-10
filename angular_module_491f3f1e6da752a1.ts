import { NgModule, Component, Injectable, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { BrowserModule } from '@angular/platform-browser';

/**
 * Serviço de exemplo para gerenciamento de dados
 */
@Injectable({
  providedIn: 'root'
})
export class DataService {
  private data: string[] = ['Item 1', 'Item 2', 'Item 3'];

  getData(): string[] {
    return this.data;
  }

  addItem(item: string): void {
    this.data.push(item);
  }

  removeItem(index: number): void {
    this.data.splice(index, 1);
  }
}

/**
 * Componente de exibição de lista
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
      <p *ngIf="items.length === 0">Nenhum item na lista</p>
    </div>
  `,
  styles: [`
    .list-container {
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    ul {
      list-style-type: none;
      padding: 0;
    }
    li {
      padding: 10px;
      margin: 5px 0;
      background-color: #f0f0f0;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    button {
      background-color: #ff4444;
      color: white;
      border: none;
      padding: 5px 10px;
      cursor: pointer;
    }
  `]
})
export class ListComponent implements OnInit {
  items: string[] = [];

  constructor(private dataService: DataService) {}

  ngOnInit(): void {
    this.items = this.dataService.getData();
  }

  remove(index: number): void {
    this.dataService.removeItem(index);
    this.items = this.dataService.getData();
  }
}

/**
 * Componente de formulário para adicionar itens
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
    .form-container {
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    input {
      padding: 10px;
      width: 200px;
      margin-right: 10px;
      border: 1px solid #ccc;
      border-radius: 4px;
    }
    button {
      background-color: #4CAF50;
      color: white;
      border: none;
      padding: 10px 20px;
      cursor: pointer;
      border-radius: 4px;
    }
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
 * Módulo principal da aplicação
 */
@NgModule({
  declarations: [
    ListComponent,
    FormComponent
  ],
  imports: [
    CommonModule,
    BrowserModule
  ],
  providers: [DataService],
  bootstrap: [ListComponent, FormComponent]
})
export class AppModule {}
