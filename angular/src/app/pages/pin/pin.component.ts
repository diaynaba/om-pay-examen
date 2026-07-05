import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';

@Component({
  selector: 'app-pin',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './pin.component.html',
  styleUrl: './pin.component.scss'
})
export class PinComponent {
  pin: string[] = [];
  error = '';
  loading = false;
  keys = ['2', '4', '8', '7', '3', '0', '6', '5', '1', '9', 'del', 'ok'];

  constructor(private authService: AuthService, private router: Router) {}

  press(key: string): void {
    this.error = '';
    if (key === 'del') {
      this.pin.pop();
      return;
    }
    if (key === 'ok') {
      this.submit();
      return;
    }
    if (this.pin.length < 4) {
      this.pin.push(key);
      if (this.pin.length === 4) {
        this.submit();
      }
    }
  }

  submit(): void {
    if (this.pin.length !== 4 || this.loading) return;
    this.loading = true;
    this.authService.verifyPin(this.pin.join('')).subscribe({
      next: (res) => {
        this.loading = false;
        if (res.success) {
          this.router.navigate(['/dashboard']);
        }
      },
      error: (err) => {
        this.loading = false;
        this.pin = [];
        this.error = err?.error?.message || 'Code secret incorrect';
      }
    });
  }

  close(): void {
    this.router.navigate(['/login']);
  }
}
