import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

@Injectable({
  providedIn: 'root'
})
export class DataService {
  private apiUrl = 'https://jsonplaceholder.typicode.com/posts'; // Пример API

  constructor(private http: HttpClient) { }

  getData() {
    return this.http.get<any[]>(this.apiUrl);
  }

  getDataById(id: number): Observable<any> {
    const url = `${this.apiUrl}/${id}`;
    return this.http.get(url);
  }

  postData(data: any) {
    return this.http.post(this.apiUrl, data);
  }

  putData(id: number, data: any) {
    const url = `${this.apiUrl}/${id}`;
    return this.http.put(url, data);
  }

  deleteData(id: number) {
    const url = `${this.apiUrl}/${id}`;
    return this.http.delete(url);
  }
}