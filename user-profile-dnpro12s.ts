import { Component, Input } from '@angular/core';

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
    <div class="user-profile">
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
          <div *ngIf="user.address" class="address-section">
            <h4>Address</h4>
            <div class="detail-item">
              <label>Street:</label>
              <span>{{ user.address.street }}</span>
            </div>
            <div class="detail-item">
              <label>Suite:</label>
              <span>{{ user.address.suite }}</span>
            </div>
            <div class="detail-item">
              <label>City:</label>
              <span>{{ user.address.city }}</span>
            </div>
            <div class="detail-item">
              <label>Zipcode:</label>
              <span>{{ user.address.zipcode }}</span>
            </div>
          </div>
          <div *ngIf="user.company" class="company-section">
            <h4>Company</h4>
            <div class="detail-item">
              <label>Name:</label>
              <span>{{ user.company.name }}</span>
            </div>
            <div class="detail-item">
              <label>Catch Phrase:</label>
              <span>{{ user.company.catchPhrase }}</span>
            </div>
            <div class="detail-item">
              <label>BS:</label>
              <span>{{ user.company.bs }}</span>
            </div>
          </div>
        </div>
      </div>
      <div *ngIf="!user" class="no-user">
        <p>No user data available</p>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-card {
      background-color: #f9f9f9;
      padding: 20px;
      border-radius: 6px;
    }
    
    .profile-header {
      border-bottom: 1px solid #eee;
      padding-bottom: 15px;
      margin-bottom: 15px;
    }
    
    .username {
      color: #666;
      font-style: italic;
    }
    
    .profile-details {
      display: flex;
      flex-direction: column;
    }
    
    .detail-item {
      display: flex;
      margin-bottom: 10px;
    }
    
    .detail-item label {
      font-weight: bold;
      min-width: 120px;
      color: #333;
    }
    
    .detail-item span {
      flex: 1;
      color: #555;
    }
    
    .address-section, .company-section {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
    }
    
    h4 {
      margin-bottom: 10px;
      color: #444;
    }
    
    .no-user {
      text-align: center;
      color: #888;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: User | null = null;
}