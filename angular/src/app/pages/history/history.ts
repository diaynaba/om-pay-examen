import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-history',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './history.html',
  styleUrl: './history.scss'
})
export class HistoryComponent {

  operations = [

    {
      type:'Transfert',
      amount:-10000,
      date:'05/07/2026'
    },

    {
      type:'Paiement',
      amount:-2500,
      date:'04/07/2026'
    }

  ];

}