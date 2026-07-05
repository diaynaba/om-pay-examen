import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router, RouterModule } from '@angular/router';

@Component({
  selector: 'app-login',
  standalone: true,
  imports: [CommonModule, FormsModule, RouterModule],
  templateUrl: './login.html',
  styleUrl: './login.scss'
})
export class LoginComponent {

  phone = '';

  constructor(private router: Router) {}

  login() {
    if (this.phone.trim().length < 9) {
      alert('Numéro invalide');
      return;
    }

    localStorage.setItem('phone', this.phone);
    this.router.navigate(['/pin']);
  }

}