import { Injectable } from '@angular/core';
import { HttpClient, HttpParams } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface ApiResponse<T = any> {
  data?: T;
  message?: string;
  status?: number;
}

@Injectable({
  providedIn: 'root'
})
export class RandomDataService {
  private apiUrl = 'https://jsonplaceholder.typicode.com'; // Example API

  constructor(private http: HttpClient) { }

  /**
   * Fetches data from the specified endpoint
   * @param endpoint The API endpoint to fetch from
   * @returns Observable<ApiResponse>
   */
  fetchData<T>(endpoint: string): Observable<ApiResponse<T>> {
    return this.http.get<ApiResponse<T>>(`${this.apiUrl}/${endpoint}`);
  }

  /**
   * Fetches data with query parameters
   * @param endpoint The API endpoint to fetch from
   * @param params Optional query parameters
   * @returns Observable<ApiResponse>
   */
  fetchDataWithParams<T>(endpoint: string, params?: { [key: string]: string | number }): Observable<ApiResponse<T>> {
    let httpParams = new HttpParams();
    if (params) {
      Object.keys(params).forEach(key => {
        httpParams = httpParams.set(key, params[key].toString());
      });
    }
    
    return this.http.get<ApiResponse<T>>(`${this.apiUrl}/${endpoint}`, { params: httpParams });
  }

  /**
   * Posts data to the specified endpoint
   * @param endpoint The API endpoint to post to
   * @param body The data to post
   * @returns Observable<ApiResponse>
   */
  postData<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    return this.http.post<ApiResponse<T>>(`${this.apiUrl}/${endpoint}`, body);
  }

  /**
   * Puts data to the specified endpoint
   * @param endpoint The API endpoint to put to
   * @param body The data to put
   * @returns Observable<ApiResponse>
   */
  putData<T>(endpoint: string, body: any): Observable<ApiResponse<T>> {
    return this.http.put<ApiResponse<T>>(`${this.apiUrl}/${endpoint}`, body);
  }

  /**
   * Deletes data at the specified endpoint
   * @param endpoint The API endpoint to delete from
   * @returns Observable<ApiResponse>
   */
  deleteData<T>(endpoint: string): Observable<ApiResponse<T>> {
    return this.http.delete<ApiResponse<T>>(`${this.apiUrl}/${endpoint}`);
  }
}