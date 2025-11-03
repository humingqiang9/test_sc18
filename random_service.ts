import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataService {
  getData<T>(url: string): Observable<T>;
  postData<T>(url: string, data: any): Observable<T>;
  putData<T>(url: string, data: any): Observable<T>;
  deleteData<T>(url: string): Observable<T>;
}

@Injectable({
  providedIn: 'root'
})
export class HttpService implements DataService {
  private httpOptions = {
    headers: new HttpHeaders({
      'Content-Type': 'application/json'
    })
  };

  constructor(private http: HttpClient) { }

  /**
   * GET request
   */
  getData<T>(url: string): Observable<T> {
    return this.http.get<T>(url, this.httpOptions);
  }

  /**
   * POST request
   */
  postData<T>(url: string, data: any): Observable<T> {
    return this.http.post<T>(url, data, this.httpOptions);
  }

  /**
   * PUT request
   */
  putData<T>(url: string, data: any): Observable<T> {
    return this.http.put<T>(url, data, this.httpOptions);
  }

  /**
   * DELETE request
   */
  deleteData<T>(url: string): Observable<T> {
    return this.http.delete<T>(url, this.httpOptions);
  }
}