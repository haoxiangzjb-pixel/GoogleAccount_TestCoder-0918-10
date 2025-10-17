import { Component, OnInit } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  username: string;
  phone: string;
  website: string;
  address?: {
    street: string;
    suite: string;
    city: string;
    zipcode: string;
  };
  company?: {
    name: string;
    catchPhrase: string;
    bs: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <h2>User Profile</h2>
      <div *ngIf="user" class="profile-card">
        <div class="profile-header">
          <h3>{{ user.name }}</h3>
          <p class="username">@{{ user.username }}</p>
        </div>
        <div class="profile-details">
          <div class="detail-item">
            <label>Email:</label>
            <span>{{ user.email }}</span>
          </div>
          <div class="detail-item">
            <label>Phone:</label>
            <span>{{ user.phone }}</span>
          </div>
          <div class="detail-item">
            <label>Website:</label>
            <span>{{ user.website }}</span>
          </div>
          <div *ngIf="user.address" class="detail-item">
            <label>Address:</label>
            <span>{{ user.address.street }}, {{ user.address.city }} {{ user.address.zipcode }}</span>
          </div>
          <div *ngIf="user.company" class="detail-item">
            <label>Company:</label>
            <span>{{ user.company.name }}</span>
          </div>
        </div>
      </div>
      <div *ngIf="!user" class="loading">
        Loading user profile...
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      background-color: #f9f9f9;
    }
    
    .profile-header h3 {
      margin: 0 0 10px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 15px 0;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 10px;
      padding-bottom: 10px;
      border-bottom: 1px solid #eee;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 100px;
      color: #555;
    }
    
    .detail-item span {
      flex: 1;
    }
    
    .loading {
      text-align: center;
      padding: 20px;
      color: #666;
    }
  `]
})
export class UserProfileComponent implements OnInit {
  user: User | null = null;

  ngOnInit(): void {
    // Simulate loading user data
    this.loadUserProfile();
  }

  loadUserProfile(): void {
    // This would typically come from a service
    setTimeout(() => {
      this.user = {
        id: 1,
        name: 'John Doe',
        email: 'john.doe@example.com',
        username: 'johndoe',
        phone: '(123) 456-7890',
        website: 'johndoe.example.com',
        address: {
          street: '123 Main St',
          suite: 'Apt 4B',
          city: 'New York',
          zipcode: '10001'
        },
        company: {
          name: 'Example Corp',
          catchPhrase: 'Innovative solutions',
          bs: 'synergize scalable web services'
        }
      };
    }, 1000);
  }
}