import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  // Define your response interface here based on your API
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = ''; // Set your base URL here

  constructor(private http: HttpClient) { }

  /**
   * Makes a GET request to the specified endpoint
   * @param endpoint The API endpoint to fetch data from
   * @returns Observable containing the response data
   */
  getData<T = DataResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url);
  }

  /**
   * Makes a POST request to the specified endpoint
   * @param endpoint The API endpoint to send data to
   * @param data The data to send in the request body
   * @returns Observable containing the response data
   */
  postData<T = DataResponse>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.post<T>(url, data);
  }

  /**
   * Makes a PUT request to the specified endpoint
   * @param endpoint The API endpoint to update data at
   * @param data The data to update
   * @returns Observable containing the response data
   */
  putData<T = DataResponse>(endpoint: string, data: any): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.put<T>(url, data);
  }

  /**
   * Makes a DELETE request to the specified endpoint
   * @param endpoint The API endpoint to delete data from
   * @returns Observable containing the response data
   */
  deleteData<T = DataResponse>(endpoint: string): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.delete<T>(url);
  }

  /**
   * Makes a GET request with custom headers
   * @param endpoint The API endpoint to fetch data from
   * @param headers Optional HTTP headers to include in the request
   * @returns Observable containing the response data
   */
  getDataWithHeaders<T = DataResponse>(endpoint: string, headers: HttpHeaders): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    return this.http.get<T>(url, { headers });
  }
}