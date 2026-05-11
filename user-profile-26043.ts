import { Component, Input } from '@angular/core';

export interface UserProfile {
  name: string;
  username: string;
  email: string;
  avatar?: string;
  bio?: string;
  location?: string;
  website?: string;
  followers?: number;
  following?: number;
  repositories?: number;
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="profile-card">
      <div class="profile-header">
        <img 
          [src]="user.avatar || 'https://via.placeholder.com/150'" 
          [alt]="user.name"
          class="avatar"
        >
        <h2 class="name">{{ user.name }}</h2>
        <p class="username">@{{ user.username }}</p>
      </div>
      
      <div class="profile-body">
        <p *ngIf="user.bio" class="bio">{{ user.bio }}</p>
        
        <div class="info-item" *ngIf="user.location">
          <span class="icon">📍</span>
          <span>{{ user.location }}</span>
        </div>
        
        <div class="info-item" *ngIf="user.email">
          <span class="icon">📧</span>
          <a [href]="'mailto:' + user.email">{{ user.email }}</a>
        </div>
        
        <div class="info-item" *ngIf="user.website">
          <span class="icon">🌐</span>
          <a [href]="user.website" target="_blank" rel="noopener noreferrer">{{ user.website }}</a>
        </div>
        
        <div class="stats" *ngIf="hasStats">
          <div class="stat-item">
            <span class="stat-value">{{ user.followers || 0 }}</span>
            <span class="stat-label">Followers</span>
          </div>
          <div class="stat-item">
            <span class="stat-value">{{ user.following || 0 }}</span>
            <span class="stat-label">Following</span>
          </div>
          <div class="stat-item">
            <span class="stat-value">{{ user.repositories || 0 }}</span>
            <span class="stat-label">Repositories</span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .profile-card {
      background: #fff;
      border-radius: 12px;
      box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
      max-width: 400px;
      margin: 20px auto;
      overflow: hidden;
      font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
    }

    .profile-header {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      padding: 30px 20px;
      text-align: center;
      color: white;
    }

    .avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      border: 4px solid white;
      object-fit: cover;
      margin-bottom: 15px;
    }

    .name {
      font-size: 24px;
      font-weight: 600;
      margin: 0 0 5px 0;
    }

    .username {
      font-size: 14px;
      opacity: 0.9;
      margin: 0;
    }

    .profile-body {
      padding: 20px;
    }

    .bio {
      color: #555;
      line-height: 1.6;
      margin-bottom: 20px;
    }

    .info-item {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-bottom: 12px;
      color: #666;
      font-size: 14px;
    }

    .info-item .icon {
      font-size: 16px;
    }

    .info-item a {
      color: #667eea;
      text-decoration: none;
    }

    .info-item a:hover {
      text-decoration: underline;
    }

    .stats {
      display: flex;
      justify-content: space-around;
      padding-top: 20px;
      margin-top: 20px;
      border-top: 1px solid #eee;
    }

    .stat-item {
      text-align: center;
    }

    .stat-value {
      display: block;
      font-size: 20px;
      font-weight: 600;
      color: #333;
    }

    .stat-label {
      font-size: 12px;
      color: #888;
      text-transform: uppercase;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile = {
    name: 'John Doe',
    username: 'johndoe',
    email: 'john.doe@example.com',
    avatar: '',
    bio: 'Software developer passionate about creating amazing user experiences.',
    location: 'San Francisco, CA',
    website: 'https://johndoe.dev',
    followers: 1234,
    following: 567,
    repositories: 89
  };

  get hasStats(): boolean {
    return this.user.followers !== undefined || 
           this.user.following !== undefined || 
           this.user.repositories !== undefined;
  }
}
