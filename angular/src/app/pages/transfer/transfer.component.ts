import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute, Router } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { TransferService } from '../../core/services/transfer.service';

@Component({
  selector: 'app-transfer',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './transfer.component.html',
  styleUrl: './transfer.component.scss'
})
export class TransferComponent implements OnInit {
  receiverPhone = '';
  amount: number | null = null;
  loading = false;
  error = '';
  success = false;

  constructor(
    private route: ActivatedRoute,
    private router: Router,
    private authService: AuthService,
    private transferService: TransferService
  ) {}

  ngOnInit(): void {
    this.route.queryParams.subscribe(params => {
      if (params['phone']) this.receiverPhone = params['phone'];
      if (params['amount']) this.amount = +params['amount'];
    });
  }

  transfer(): void {
    const user = this.authService.getCurrentUser();
    if (!user || !this.receiverPhone || !this.amount) return;
    this.loading = true;
    this.error = '';

    this.transferService.transfer({
      senderPhone: user.phone,
      receiverPhone: this.receiverPhone,
      amount: this.amount
    }).subscribe({
      next: () => {
        this.loading = false;
        this.success = true;
        setTimeout(() => this.router.navigate(['/dashboard']), 1500);
      },
      error: (err) => {
        this.loading = false;
        this.error = err?.error?.message || 'Transfert échoué';
      }
    });
  }

  back(): void {
    this.router.navigate(['/dashboard']);
  }
}
