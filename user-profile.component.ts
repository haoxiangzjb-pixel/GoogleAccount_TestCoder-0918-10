import { Component, Input } from '@angular/core';

interface User {
  id: number;
  name: string;
  email: string;
  phone: string;
  address?: string;
  avatar?: string;
  bio?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="user.name" 
          class="avatar">
        <div class="default-avatar" *ngIf="!user.avatar">{{ getInitials(user.name) }}</div>
      </div>
      
      <div class="profile-details">
        <h2>{{ user.name }}</h2>
        <div class="info-item">
          <strong>Email:</strong> {{ user.email }}
        </div>
        <div class="info-item">
          <strong>Phone:</strong> {{ user.phone }}
        </div>
        <div class="info-item" *ngIf="user.address">
          <strong>Address:</strong> {{ user.address }}
        </div>
        <div class="bio" *ngIf="user.bio">
          <strong>About:</strong> {{ user.bio }}
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 20px auto;
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      box-shadow: 0 2px 10px rgba(0,0,0,0.1);
      text-align: center;
    }
    
    .profile-header {
      margin-bottom: 15px;
    }
    
    .avatar {
      width: 100px;
      height: 100px;
      border-radius: 50%;
      object-fit: cover;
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
      font-size: 24px;
      font-weight: bold;
      margin: 0 auto;
    }
    
    .profile-details h2 {
      margin-top: 0;
      color: #333;
    }
    
    .info-item {
      margin: 10px 0;
      text-align: left;
    }
    
    .bio {
      margin-top: 15px;
      padding-top: 15px;
      border-top: 1px solid #eee;
      text-align: left;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: User;

  getInitials(name: string): string {
    const names = name.split(' ');
    const initials = names.map(n => n.charAt(0)).join('');
    return initials.substring(0, 2).toUpperCase();
  }
}