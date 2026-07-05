import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';

@Component({
  selector: 'app-login',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './login.component.html',
  styleUrl: './login.component.scss'
})
export class LoginComponent {
  phone = '';
  loading = false;
  error = '';

  constructor(private authService: AuthService, private router: Router) {}

  onSubmit(): void {
    if (!this.phone) return;
    this.loading = true;
    this.error = '';

    this.authService.login(this.phone).subscribe({
      next: () => {
        this.loading = false;
        this.router.navigate(['/pin']);
      },
      error: (err) => {
        this.loading = false;
        this.error = err?.error?.message || 'Numéro non reconnu';
      }
    });
  }
}
