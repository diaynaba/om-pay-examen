import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-dashboard',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './dashboard.html',
  styleUrl: './dashboard.scss'
})
export class DashboardComponent {

  showBalance = false;

  balance = 850000;

  history = [

    {

      type:'Transfert',

      amount:-10000,

      date:'Aujourd\'hui'

    },

    {

      type:'Paiement',

      amount:-2500,

      date:'Hier'

    }

  ];

}