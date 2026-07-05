import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { Router } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { TransactionService } from '../../core/services/transaction.service';
import { TransactionDto } from '../../core/models/transaction.model';
import { UserDto } from '../../core/models/user.model';

@Component({
  selector: 'app-dashboard',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './dashboard.component.html',
  styleUrl: './dashboard.component.scss'
})
export class DashboardComponent implements OnInit {
  user: UserDto | null = null;
  balanceHidden = true;
  mode: 'pay' | 'transfer' = 'pay';
  target = '';
  amount: number | null = null;
  transactions: TransactionDto[] = [];
  menuOpen = false;

  constructor(
    private authService: AuthService,
    private transactionService: TransactionService,
    private router: Router
  ) {}

  ngOnInit(): void {
    this.user = this.authService.getCurrentUser();
    if (this.user) {
      this.transactionService.getHistory(this.user.phone).subscribe({
        next: (txs) => (this.transactions = txs.slice(0, 5)),
        error: () => (this.transactions = [])
      });
    }
  }

  toggleBalance(): void {
    this.balanceHidden = !this.balanceHidden;
  }

  toggleMenu(): void {
    this.menuOpen = !this.menuOpen;
  }

  validate(): void {
    if (!this.target || !this.amount) return;
    if (this.mode === 'pay') {
      this.router.navigate(['/payment'], { queryParams: { code: this.target, amount: this.amount } });
    } else {
      this.router.navigate(['/transfer'], { queryParams: { phone: this.target, amount: this.amount } });
    }
  }

  goHistory(): void {
    this.router.navigate(['/history']);
  }

  goSettings(): void {
    this.router.navigate(['/settings']);
  }

  logout(): void {
    this.authService.logout();
    this.router.navigate(['/login']);
  }
}
