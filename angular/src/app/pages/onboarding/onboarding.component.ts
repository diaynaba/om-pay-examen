import { Component } from '@angular/core';
import { Router } from '@angular/router';
import { CommonModule } from '@angular/common';

@Component({
  selector: 'app-onboarding',
  standalone: true,
  imports: [CommonModule],
  templateUrl: './onboarding.component.html',
  styleUrl: './onboarding.component.scss'
})
export class OnboardingComponent {
  slides = [
    { title: 'Transférer de l\'argent', text: 'Envoyez rapidement et en toute sécurité de l\'argent à un proche qui possède un compte Orange Money.' },
    { title: 'Payer vos achats', text: 'Réglez vos achats chez les marchands partenaires directement depuis votre téléphone.' },
    { title: 'Suivez votre historique', text: 'Consultez à tout moment le détail de toutes vos opérations.' }
  ];
  current = 0;

  constructor(private router: Router) {}

  next(): void {
    if (this.current < this.slides.length - 1) {
      this.current++;
    } else {
      this.router.navigate(['/login']);
    }
  }

  goToLogin(): void {
    this.router.navigate(['/login']);
  }
}
