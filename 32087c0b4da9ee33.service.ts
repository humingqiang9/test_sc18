import { Injectable } from '@angular/core';
import { HttpClient, HttpErrorResponse } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

@Injectable({
  providedIn: 'root'
})
export class DataService {
  
  private apiUrl = 'https://jsonplaceholder.typicode.com/posts';

  constructor(private http: HttpClient) { }

  // Получение всех данных
  getAllData(): Observable<any[]> {
    return this.http.get<any[]>(this.apiUrl)
      .pipe(
        retry(2),
        catchError(this.handleError)
      );
  }

  // Получение данных по ID
  getDataById(id: number): Observable<any> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.get<any>(url)
      .pipe(
        retry(2),
        catchError(this.handleError)
      );
  }

  // Добавление данных
  addData(data: any): Observable<any> {
    return this.http.post<any>(this.apiUrl, data)
      .pipe(
        retry(2),
        catchError(this.handleError)
      );
  }

  // Обновление данных
  updateData(id: number, data: any): Observable<any> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.put<any>(url, data)
      .pipe(
        retry(2),
        catchError(this.handleError)
      );
  }

  // Удаление данных
  deleteData(id: number): Observable<any> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.delete<any>(url)
      .pipe(
        retry(2),
        catchError(this.handleError)
      );
  }

  // Обработка ошибок
  private handleError(error: HttpErrorResponse) {
    let errorMessage = '';
    if (error.error instanceof ErrorEvent) {
      // Клиентская ошибка
      errorMessage = `Ошибка: ${error.error.message}`;
    } else {
      // Ошибка сервера
      errorMessage = `Код ошибки: ${error.status}, сообщение: ${error.message}`;
    }
    console.error(errorMessage);
    return throwError(() => new Error(errorMessage));
  }
}
