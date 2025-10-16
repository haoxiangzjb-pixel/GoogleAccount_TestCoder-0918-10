import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  bio?: string;
  avatar?: string;
  joinDate: string;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-container">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="avatar">
        <div *ngIf="!user.avatar" class="default-avatar">
          {{ user.name.charAt(0) | uppercase }}
        </div>
        <div class="user-info">
          <h1>{{ user.name }}</h1>
          <p class="username">@{{ user.username }}</p>
          <p class="email">{{ user.email }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div *ngIf="user.bio" class="bio">
          <h3>About</h3>
          <p>{{ user.bio }}</p>
        </div>
        
        <div class="details-grid">
          <div *ngIf="user.location" class="detail-item">
            <strong>Location:</strong> {{ user.location }}
          </div>
          <div class="detail-item">
            <strong>Member since:</strong> {{ user.joinDate | date }}
          </div>
          <div class="detail-item">
            <strong>User ID:</strong> {{ user.id }}
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-container {
      max-width: 600px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
      padding-bottom: 20px;
      border-bottom: 1px solid #eee;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
      margin-right: 20px;
    }
    
    .default-avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      background-color: #007bff;
      color: white;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 40px;
      font-weight: bold;
      margin-right: 20px;
    }
    
    .user-info h1 {
      margin: 0 0 5px 0;
      font-size: 24px;
    }
    
    .username {
      color: #666;
      margin: 0 0 5px 0;
      font-size: 16px;
    }
    
    .email {
      color: #888;
      margin: 0;
      font-size: 14px;
    }
    
    .bio h3 {
      margin-top: 0;
      color: #333;
    }
    
    .details-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 10px;
    }
    
    .detail-item {
      padding: 10px;
      background-color: #f8f9fa;
      border-radius: 4px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}