// Exemplo de módulo Angular com componentes e serviços
// Arquivo gerado aleatoriamente

import { NgModule } from '@angular/core';
import { BrowserModule } from '@angular/platform-browser';
import { HttpClientModule } from '@angular/common/http';

import { AppComponent } from './app.component';
import { HomeComponent } from './home/home.component';
import { AboutComponent } from './about/about.component';
import { UserService } from './user.service';
import { DataComponent } from './data/data.component';

@NgModule({
  declarations: [
    AppComponent,
    HomeComponent,
    AboutComponent,
    DataComponent
  ],
  imports: [
    BrowserModule,
    HttpClientModule
  ],
  providers: [UserService],
  bootstrap: [AppComponent]
})
export class AppModule { }

// Componente de exemplo
import { Component } from '@angular/core';

@Component({
  selector: 'app-root',
  template: `
    <h1>Aplicação Angular</h1>
    <app-home></app-home>
    <app-about></app-about>
    <app-data></app-data>
  `
})
export class AppComponent {}

@Component({
  selector: 'app-home',
  template: '<div><h2>Home Component</h2><p>Bem-vindo à página inicial!</p></div>'
})
export class HomeComponent {}

@Component({
  selector: 'app-about',
  template: '<div><h2>About Component</h2><p>Sobre esta aplicação.</p></div>'
})
export class AboutComponent {}

@Component({
  selector: 'app-data',
  template: '<div><h2>Data Component</h2><p>Dados carregados via serviço.</p></div>'
})
export class DataComponent {}

// Serviço de exemplo
import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class UserService {
  private apiUrl = 'https://jsonplaceholder.typicode.com/users';

  constructor(private http: HttpClient) { }

  getUsers(): Observable<any[]> {
    return this.http.get<any[]>(this.apiUrl);
  }

  getUser(id: number): Observable<any> {
    return this.http.get<any>(`${this.apiUrl}/${id}`);
  }
}