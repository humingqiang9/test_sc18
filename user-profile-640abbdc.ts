import { Component, Input } from '@angular/core';

export interface UserProfile {
  id?: number;
  name?: string;
  email?: string;
  username?: string;
  phone?: string;
  website?: string;
  address?: {
    street?: string;
    suite?: string;
    city?: string;
    zipcode?: string;
    geo?: {
      lat?: string;
      lng?: string;
    };
  };
  company?: {
    name?: string;
    catchPhrase?: string;
    bs?: string;
  };
}

@Component({
  selector: 'app-user-profile',
  template: `
    <div class="user-profile" *ngIf="user">
      <h2>User Profile</h2>
      <div class="profile-info">
        <p><strong>Name:</strong> {{ user.name }}</p>
        <p><strong>Username:</strong> {{ user.username }}</p>
        <p><strong>Email:</strong> {{ user.email }}</p>
        <p><strong>Phone:</strong> {{ user.phone }}</p>
        <p><strong>Website:</strong> {{ user.website }}</p>
        
        <div *ngIf="user.address" class="address-section">
          <h3>Address</h3>
          <p><strong>Street:</strong> {{ user.address.street }}</p>
          <p><strong>Suite:</strong> {{ user.address.suite }}</p>
          <p><strong>City:</strong> {{ user.address.city }}</p>
          <p><strong>Zipcode:</strong> {{ user.address.zipcode }}</p>
          
          <div *ngIf="user.address.geo" class="geo-section">
            <h4>Geographic Coordinates</h4>
            <p><strong>Latitude:</strong> {{ user.address.geo.lat }}</p>
            <p><strong>Longitude:</strong> {{ user.address.geo.lng }}</p>
          </div>
        </div>
        
        <div *ngIf="user.company" class="company-section">
          <h3>Company</h3>
          <p><strong>Name:</strong> {{ user.company.name }}</p>
          <p><strong>Catch Phrase:</strong> {{ user.company.catchPhrase }}</p>
          <p><strong>BS:</strong> {{ user.company.bs }}</p>
        </div>
      </div>
    </div>
    
    <div *ngIf="!user" class="no-user">
      <p>No user data available.</p>
    </div>
  `,
  styles: [`
    .user-profile {
      border: 1px solid #ddd;
      border-radius: 8px;
      padding: 20px;
      margin: 10px;
      font-family: Arial, sans-serif;
      max-width: 600px;
    }
    
    .profile-info p {
      margin: 8px 0;
    }
    
    h2, h3, h4 {
      color: #333;
      margin-top: 16px;
      margin-bottom: 8px;
    }
    
    .address-section, .company-section, .geo-section {
      border-left: 3px solid #007bff;
      padding-left: 15px;
      margin-left: 5px;
    }
    
    .no-user {
      text-align: center;
      color: #666;
      font-style: italic;
    }
  `]
})
export class UserProfileComponent {
  @Input() user: UserProfile | null = null;
}