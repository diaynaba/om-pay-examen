import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { FormsModule } from '@angular/forms';

@Component({
  selector: 'app-payment',
  standalone: true,
  imports: [CommonModule, FormsModule],
  templateUrl: './payment.html',
  styleUrl: './payment.scss'
})
export class PaymentComponent {

  merchantCode = '';
  amount = 0;

  pay() {
    alert('Paiement effectué avec succès');
  }
}