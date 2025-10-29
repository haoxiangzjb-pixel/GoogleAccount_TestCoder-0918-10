import { Component, OnInit } from '@angular/core';
import { DataFetchService } from './data-fetch.service';

@Component({
  selector: 'app-random-component',
  template: `
    <div>
      <h2>Data from API</h2>
      <ul>
        <li *ngFor="let item of data">{{ item.title || item.name }}</li>
      </ul>
      <button (click)="fetchData()">Refresh Data</button>
    </div>
  `,
  providers: [DataFetchService]
})
export class RandomComponent implements OnInit {
  data: any[] = [];

  constructor(private dataFetchService: DataFetchService) {}

  ngOnInit(): void {
    this.fetchData();
  }

  fetchData(): void {
    // Example: fetching posts from JSONPlaceholder API
    this.dataFetchService.getData<any[]>('posts').subscribe({
      next: (response) => {
        this.data = response;
        console.log('Data fetched successfully:', response);
      },
      error: (error) => {
        console.error('Error fetching data:', error);
      }
    });
  }

  // Example of POST request
  createPost(): void {
    const newPost = {
      title: 'New Post',
      body: 'This is a new post',
      userId: 1
    };

    this.dataFetchService.postData('posts', newPost).subscribe({
      next: (response) => {
        console.log('Post created:', response);
        this.fetchData(); // Refresh the list
      },
      error: (error) => {
        console.error('Error creating post:', error);
      }
    });
  }
}