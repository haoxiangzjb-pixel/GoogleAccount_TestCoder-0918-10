import { Injectable } from '@angular/core';
import { HttpClient, HttpHeaders, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiServiceConfig {
  baseUrl?: string;
}

@Injectable({
  providedIn: 'root'
})
export class ApiService {
  private baseUrl = '';

  constructor(private http: HttpClient) {}

  /**
   * Set base URL for the API
   */
  setBaseUrl(url: string): void {
    this.baseUrl = url;
  }

  /**
   * GET request
   */
  get<T>(endpoint: string, options?: any): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.get<T>(url, options);
  }

  /**
   * POST request
   */
  post<T>(endpoint: string, body: any, options?: any): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.post<T>(url, body, options);
  }

  /**
   * PUT request
   */
  put<T>(endpoint: string, body: any, options?: any): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.put<T>(url, body, options);
  }

  /**
   * DELETE request
   */
  delete<T>(endpoint: string, options?: any): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.delete<T>(url, options);
  }

  /**
   * PATCH request
   */
  patch<T>(endpoint: string, body: any, options?: any): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.patch<T>(url, body, options);
  }

  /**
   * Custom request with method specification
   */
  request<T>(method: string, endpoint: string, options?: any): Observable<T> {
    const url = this.baseUrl ? `${this.baseUrl}/${endpoint}` : endpoint;
    return this.http.request<T>(method, url, options);
  }
}