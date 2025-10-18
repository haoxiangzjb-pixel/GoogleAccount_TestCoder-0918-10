import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface DataResponse {
  // Define your data structure here based on your API response
  [key: string]: any;
}

@Injectable({
  providedIn: 'root'
})
export class DataFetcherService {
  private baseUrl = 'https://api.example.com'; // Replace with your API endpoint

  constructor(private http: HttpClient) { }

  /**
   * Fetch data from the API
   * @returns Observable containing the API response
   */
  getData(): Observable<DataResponse> {
    return this.http.get<DataResponse>(`${this.baseUrl}/data`);
  }

  /**
   * Fetch data with parameters
   * @param params Query parameters to include in the request
   * @returns Observable containing the API response
   */
  getDataWithParams(params: { [key: string]: string | number }): Observable<DataResponse> {
    return this.http.get<DataResponse>(`${this.baseUrl}/data`, { params });
  }

  /**
   * Post data to the API
   * @param data Data to send in the request body
   * @returns Observable containing the API response
   */
  postData(data: any): Observable<DataResponse> {
    return this.http.post<DataResponse>(`${this.baseUrl}/data`, data);
  }

  /**
   * Put data to the API
   * @param id ID of the resource to update
   * @param data Data to send in the request body
   * @returns Observable containing the API response
   */
  putData(id: string, data: any): Observable<DataResponse> {
    return this.http.put<DataResponse>(`${this.baseUrl}/data/${id}`, data);
  }

  /**
   * Delete data from the API
   * @param id ID of the resource to delete
   * @returns Observable containing the API response
   */
  deleteData(id: string): Observable<DataResponse> {
    return this.http.delete<DataResponse>(`${this.baseUrl}/data/${id}`);
  }
}