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
  private defaultBaseUrl = 'https://api.example.com';

  constructor(private http: HttpClient) {}

  /**
   * GET request
   * @param endpoint API endpoint to call
   * @param config Optional configuration
   * @returns Observable of the response
   */
  get<T>(endpoint: string, config?: ApiServiceConfig): Observable<T> {
    const url = this.buildUrl(endpoint, config?.baseUrl);
    return this.http.get<T>(url);
  }

  /**
   * POST request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @param config Optional configuration
   * @returns Observable of the response
   */
  post<T>(endpoint: string, body: any, config?: ApiServiceConfig): Observable<T> {
    const url = this.buildUrl(endpoint, config?.baseUrl);
    return this.http.post<T>(url, body);
  }

  /**
   * PUT request
   * @param endpoint API endpoint to call
   * @param body Request body
   * @param config Optional configuration
   * @returns Observable of the response
   */
  put<T>(endpoint: string, body: any, config?: ApiServiceConfig): Observable<T> {
    const url = this.buildUrl(endpoint, config?.baseUrl);
    return this.http.put<T>(url, body);
  }

  /**
   * DELETE request
   * @param endpoint API endpoint to call
   * @param config Optional configuration
   * @returns Observable of the response
   */
  delete<T>(endpoint: string, config?: ApiServiceConfig): Observable<T> {
    const url = this.buildUrl(endpoint, config?.baseUrl);
    return this.http.delete<T>(url);
  }

  /**
   * Builds the full URL for the API call
   */
  private buildUrl(endpoint: string, baseUrl?: string): string {
    const base = baseUrl || this.defaultBaseUrl;
    // Ensure proper URL formatting
    if (base.endsWith('/') && endpoint.startsWith('/')) {
      return base + endpoint.substring(1);
    } else if (!base.endsWith('/') && !endpoint.startsWith('/')) {
      return base + '/' + endpoint;
    }
    return base + endpoint;
  }
}