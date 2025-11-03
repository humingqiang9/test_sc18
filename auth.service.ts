import { Injectable } from '@angular/core';
import { BehaviorSubject, Observable } from 'rxjs';

export interface User {
  id: string;
  email: string;
  name: string;
}

@Injectable({
  providedIn: 'root'
})
export class AuthService {
  private currentUserSubject = new BehaviorSubject<User | null>(null);
  public currentUser$ = this.currentUserSubject.asObservable();

  constructor() {
    // Verificar si hay un usuario en sesión al iniciar el servicio
    this.checkSession();
  }

  /**
   * Iniciar sesión con email y contraseña
   */
  login(email: string, password: string): Observable<boolean> {
    // Simulación de petición al backend
    return new Observable(observer => {
      setTimeout(() => {
        if (email && password) {
          const mockUser: User = {
            id: '1',
            email: email,
            name: email.split('@')[0]
          };
          localStorage.setItem('currentUser', JSON.stringify(mockUser));
          this.currentUserSubject.next(mockUser);
          observer.next(true);
        } else {
          observer.next(false);
        }
        observer.complete();
      }, 500);
    });
  }

  /**
   * Cerrar sesión
   */
  logout(): void {
    localStorage.removeItem('currentUser');
    this.currentUserSubject.next(null);
  }

  /**
   * Verificar si hay una sesión activa
   */
  isLoggedIn(): boolean {
    const user = this.getCurrentUser();
    return user !== null;
  }

  /**
   * Obtener el usuario actual
   */
  getCurrentUser(): User | null {
    const userStr = localStorage.getItem('currentUser');
    if (userStr) {
      try {
        return JSON.parse(userStr);
      } catch (e) {
        console.error('Error parsing user data', e);
        return null;
      }
    }
    return null;
  }

  /**
   * Verificar la sesión actual
   */
  private checkSession(): void {
    const user = this.getCurrentUser();
    if (user) {
      this.currentUserSubject.next(user);
    }
  }

  /**
   * Registrar un nuevo usuario
   */
  register(email: string, password: string): Observable<boolean> {
    // Simulación de registro
    return new Observable(observer => {
      setTimeout(() => {
        // En una implementación real, aquí se haría la llamada al backend
        observer.next(true);
        observer.complete();
      }, 500);
    });
  }

  /**
   * Verificar si el token ha expirado (simulado)
   */
  isTokenExpired(): boolean {
    // En una implementación real, aquí se verificaría la expiración del token
    return false;
  }
}