import { Component, Input } from '@angular/core';

export interface UserProfile {
  id: number;
  name: string;
  email: string;
  username: string;
  bio?: string;
  avatar?: string;
  joinDate: Date;
  location?: string;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img 
          *ngIf="user.avatar" 
          [src]="user.avatar" 
          [alt]="'Avatar of ' + user.name"
          class="avatar"
        >
        <div class="user-info">
          <h2>{{ user.name }}</h2>
          <p class="username">@{{ user.username }}</p>
          <p class="email">{{ user.email }}</p>
          <p class="join-date">Member since {{ user.joinDate | date:'MMMM yyyy' }}</p>
        </div>
      </div>
      
      <div class="profile-details">
        <div *ngIf="user.bio" class="bio">
          <h3>About</h3>
          <p>{{ user.bio }}</p>
        </div>
        
        <div *ngIf="user.location" class="location">
          <h3>Location</h3>
          <p>{{ user.location }}</p>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 500px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #ddd;
      border-radius: 8px;
      font-family: Arial, sans-serif;
    }
    
    .profile-header {
      display: flex;
      align-items: center;
      margin-bottom: 20px;
    }
    
    .avatar {
      width: 80px;
      height: 80px;
      border-radius: 50%;
      margin-right: 20px;
      object-fit: cover;
    }
    
    .user-info h2 {
      margin: 0 0 5px 0;
      color: #333;
    }
    
    .username {
      color: #666;
      font-style: italic;
      margin: 0 0 5px 0;
    }
    
    .email {
      color: #888;
      margin: 0 0 5px 0;
    }
    
    .join-date {
      color: #999;
      font-size: 0.9em;
      margin: 0;
    }
    
    .profile-details h3 {
      margin: 15px 0 5px 0;
      color: #444;
      border-bottom: 1px solid #eee;
      padding-bottom: 5px;
    }
    
    .bio p, .location p {
      margin: 0;
      color: #555;
      line-height: 1.5;
    }
  `]
})
export class UserProfileComponent {
  @Input() user!: UserProfile;
}