import { Component, Input } from '@angular/core';

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile">
      <div class="profile-header">
        <img [src]="user.avatarUrl" [alt]="user.name" class="avatar" />
        <h2>{{ user.name }}</h2>
        <p class="username">@{{ user.username }}</p>
      </div>
      <div class="profile-details">
        <div class="detail-item">
          <label>Email:</label>
          <span>{{ user.email }}</span>
        </div>
        <div class="detail-item">
          <label>Location:</label>
          <span>{{ user.location }}</span>
        </div>
        <div class="detail-item">
          <label>Bio:</label>
          <p>{{ user.bio }}</p>
        </div>
        <div class="stats">
          <div class="stat">
            <strong>{{ user.followers }}</strong>
            <span>Followers</span>
          </div>
          <div class="stat">
            <strong>{{ user.following }}</strong>
            <span>Following</span>
          </div>
          <div class="stat">
            <strong>{{ user.repos }}</strong>
            <span>Repositories</span>
          </div>
        </div>
      </div>
    </div>
  `,
  styles: [`
    .user-profile {
      max-width: 400px;
      margin: 20px auto;
      padding: 20px;
      border: 1px solid #e1e4e8;
      border-radius: 8px;
      font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
    }
    .profile-header {
      text-align: center;
      margin-bottom: 20px;
    }
    .avatar {
      width: 120px;
      height: 120px;
      border-radius: 50%;
      object-fit: cover;
      border: 3px solid #e1e4e8;
    }
    h2 {
      margin: 10px 0 5px;
      color: #24292e;
    }
    .username {
      color: #6a737d;
      margin: 0;
    }
    .profile-details {
      border-top: 1px solid #e1e4e8;
      padding-top: 15px;
    }
    .detail-item {
      margin-bottom: 12px;
    }
    .detail-item label {
      font-weight: 600;
      color: #24292e;
      display: block;
      margin-bottom: 4px;
    }
    .detail-item span,
    .detail-item p {
      color: #586069;
      margin: 0;
    }
    .stats {
      display: flex;
      justify-content: space-around;
      margin-top: 20px;
      padding-top: 15px;
      border-top: 1px solid #e1e4e8;
    }
    .stat {
      text-align: center;
    }
    .stat strong {
      display: block;
      color: #0366d6;
      font-size: 18px;
    }
    .stat span {
      color: #6a737d;
      font-size: 12px;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: {
    name: string;
    username: string;
    email: string;
    location: string;
    bio: string;
    avatarUrl: string;
    followers: number;
    following: number;
    repos: number;
  } = {
    name: 'John Doe',
    username: 'johndoe',
    email: 'john.doe@example.com',
    location: 'San Francisco, CA',
    bio: 'Full-stack developer passionate about Angular and TypeScript.',
    avatarUrl: 'https://via.placeholder.com/120',
    followers: 150,
    following: 75,
    repos: 42
  };
}
