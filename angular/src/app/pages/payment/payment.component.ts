import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';
import { ActivatedRoute, Router } from '@angular/router';
import { AuthService } from '../../core/services/auth.service';
import { PaymentService } from '../../core/services/payment.service';

@Component({
  selector: 'app-payment',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './payment.component.html',
  styleUrl: './payment.component.scss'
})
export class PaymentComponent implements OnInit {
  merchantCode = '';
  amount: number | null = null;
  loading = false;
  error = '';
  success = false;

  constructor(
    private route: ActivatedRoute,
    private router: Router,
    private authService: AuthService,
    private paymentService: PaymentService
  ) {}

  ngOnInit(): void {
    this.route.queryParams.subscribe(params => {
      if (params['code']) this.merchantCode = params['code'];
      if (params['amount']) this.amount = +params['amount'];
    });
  }

  pay(): void {
    const user = this.authService.getCurrentUser();
    if (!user || !this.merchantCode || !this.amount) return;
    this.loading = true;
    this.error = '';

    this.paymentService.pay({
      payerPhone: user.phone,
      merchantCode: this.merchantCode,
      amount: this.amount
    }).subscribe({
      next: () => {
        this.loading = false;
        this.success = true;
        setTimeout(() => this.router.navigate(['/dashboard']), 1500);
      },
      error: (err) => {
        this.loading = false;
        this.error = err?.error?.message || 'Paiement échoué';
      }
    });
  }

  back(): void {
    this.router.navigate(['/dashboard']);
  }
}
