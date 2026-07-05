import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable, tap } from 'rxjs';
import { AuthResponse, UserDto } from '../models/user.model';

const API_URL = 'http://localhost:8080/api/auth';

@Injectable({ providedIn: 'root' })
export class AuthService {
  private currentUser: UserDto | null = null;
  private pendingPhone: string | null = null;

  constructor(private http: HttpClient) {
    const stored = localStorage.getItem('om_user');
    if (stored) {
      this.currentUser = JSON.parse(stored);
    }
  }

  login(phone: string): Observable<AuthResponse> {
    this.pendingPhone = phone;
    return this.http.post<AuthResponse>(`${API_URL}/login`, { phone });
  }

  verifyPin(pin: string): Observable<AuthResponse> {
    return this.http.post<AuthResponse>(`${API_URL}/verify-pin`, {
      phone: this.pendingPhone,
      pin
    }).pipe(
      tap(res => {
        if (res.success) {
          this.currentUser = res.user;
          localStorage.setItem('om_user', JSON.stringify(res.user));
          if (res.token) localStorage.setItem('om_token', res.token);
        }
      })
    );
  }

  getPendingPhone(): string | null {
    return this.pendingPhone;
  }

  getCurrentUser(): UserDto | null {
    return this.currentUser;
  }

  isAuthenticated(): boolean {
    return !!localStorage.getItem('om_token');
  }

  logout(): void {
    this.currentUser = null;
    this.pendingPhone = null;
    localStorage.removeItem('om_user');
    localStorage.removeItem('om_token');
  }
}
