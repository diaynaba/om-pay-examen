import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { TransactionService } from '../../core/services/transaction.service';
import { TransactionDto } from '../../core/models/transaction.model';

@Component({
  selector: 'app-history',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './history.component.html',
  styleUrl: './history.component.scss'
})
export class HistoryComponent implements OnInit {
  transactions: TransactionDto[] = [];

  constructor(
    private authService: AuthService,
    private transactionService: TransactionService,
    private router: Router
  ) {}

  ngOnInit(): void {
    const user = this.authService.getCurrentUser();
    if (user) {
      this.transactionService.getHistory(user.phone).subscribe({
        next: (txs) => (this.transactions = txs),
        error: () => (this.transactions = [])
      });
    }
  }

  back(): void {
    this.router.navigate(['/dashboard']);
  }
}
