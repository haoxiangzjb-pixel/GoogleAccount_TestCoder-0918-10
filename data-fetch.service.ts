import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable, throwError } from 'rxjs';
import { catchError, retry } from 'rxjs/operators';

@Injectable({
  providedIn: 'root'
})
export class DataFetchService {
  private baseUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  // GET request
  getData<T>(endpoint: string, options?: { params?: HttpParams, headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.get<T>(url, {
      params: options?.params,
      headers: options?.headers
    }).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  // POST request
  postData<T>(endpoint: string, body: any, options?: { headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.post<T>(url, body, {
      headers: options?.headers
    }).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  // PUT request
  putData<T>(endpoint: string, body: any, options?: { headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.put<T>(url, body, {
      headers: options?.headers
    }).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  // DELETE request
  deleteData<T>(endpoint: string, options?: { headers?: HttpHeaders }): Observable<T> {
    const url = `${this.baseUrl}/${endpoint}`;
    
    return this.http.delete<T>(url, {
      headers: options?.headers
    }).pipe(
      retry(1),
      catchError(this.handleError)
    );
  }

  // Error handling
  private handleError(error: any) {
    let errorMessage = '';
    if (error.error instanceof ErrorEvent) {
      // Client-side error
      errorMessage = `Error: ${error.error.message}`;
    } else {
      // Server-side error
      errorMessage = `Error Code: ${error.status}\nMessage: ${error.message}`;
    }
    console.error(errorMessage);
    return throwError(() => errorMessage);
  }
}