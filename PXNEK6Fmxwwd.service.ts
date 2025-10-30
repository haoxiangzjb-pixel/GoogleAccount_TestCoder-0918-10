import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: string;
  username: string;
  email: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  private isAuthenticatedSubject = new BehaviorSubject<boolean>(false);
  public isAuthenticated$ = this.isAuthenticatedSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario autenticado en el almacenamiento local al inicializar
    const storedUser = localStorage.getItem('currentUser');
    if (storedUser) {
      const user = JSON.parse(storedUser);
      this.currentUserSubject.next(user);
      this.isAuthenticatedSubject.next(true);
    }
  }

  login(username: string, password: string): Observable<boolean> {
    // Este es un ejemplo simple - en una aplicación real, 
    // harías una llamada HTTP a tu API de autenticación
    return new Observable(observer => {
      // Simular una llamada asíncrona
      setTimeout(() => {
        if (username && password) {
          // Crear un objeto de usuario simulado
          const user: User = {
            id: '1',
            username: username,
            email: `${username}@example.com`
          };
          
          // Almacenar el usuario actual
          this.currentUserSubject.next(user);
          this.isAuthenticatedSubject.next(true);
          
          // Guardar en localStorage para persistencia
          localStorage.setItem('currentUser', JSON.stringify(user));
          
          observer.next(true);
          observer.complete();
        } else {
          observer.next(false);
          observer.complete();
        }
      }, 500);
    });
  }

  logout(): void {
    // Eliminar el usuario actual
    this.currentUserSubject.next(null);
    this.isAuthenticatedSubject.next(false);
    
    // Limpiar el almacenamiento local
    localStorage.removeItem('currentUser');
  }

  register(username: string, email: string, password: string): Observable<boolean> {
    // Este es un ejemplo simple - en una aplicación real, 
    // harías una llamada HTTP a tu API de registro
    return new Observable(observer => {
      // Simular una llamada asíncrona
      setTimeout(() => {
        if (username && email && password) {
          // En una aplicación real, aquí registrarías al usuario en tu backend
          observer.next(true);
          observer.complete();
        } else {
          observer.next(false);
          observer.complete();
        }
      }, 500);
    });
  }

  getCurrentUser(): User | null {
    return this.currentUserSubject.value;
  }

  isAuthenticated(): boolean {
    return this.isAuthenticatedSubject.value;
  }
}