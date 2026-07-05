import { Component } from '@angular/core';
import { CommonModule } from '@angular/common';
import { Router } from '@angular/router';

@Component({
  selector: 'app-pin',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './pin.html',
  styleUrl: './pin.scss'
})
export class PinComponent {

  pin = '';

  constructor(private router: Router) {}

  press(value: string) {

    if (this.pin.length >= 4) return;

    this.pin += value;

    if (this.pin.length == 4) {

      setTimeout(() => {

        this.router.navigate(['/dashboard']);

      }, 300);

    }

  }

  remove() {

    this.pin = this.pin.substring(0, this.pin.length - 1);

  }

}