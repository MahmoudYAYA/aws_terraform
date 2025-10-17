import { Component, OnInit } from '@angular/core';
import { CommonModule } from '@angular/common';
import { RouterOutlet } from '@angular/router';
import { ApiService, User, HealthResponse } from './services/api.service';

@Component({
  selector: 'app-root',
  standalone: true,
  imports: [CommonModule, RouterOutlet],
  templateUrl: './app.html',
  styleUrl: './app.css',
})
export class AppComponent implements OnInit {
  title = 'Projet Terraform : Angular + Node.js + AWS';

  health: HealthResponse | null = null;
  users: User[] = [];
  loading = false;
  error = '';

  constructor(private apiService: ApiService) {}

  ngOnInit() {
    this.checkHealth();
    this.loadUsers();
  }

  checkHealth() {
    this.loading = true;
    this.apiService.getHealth().subscribe({
      next: (data) => {
        this.health = data;
        this.loading = false;
        console.log('✅ Backend connecté:', data);
      },
      error: (err) => {
        this.error =
          '❌ Impossible de se connecter au backend. Vérifiez que le serveur tourne sur http://localhost:3000';
        this.loading = false;
        console.error('Erreur:', err);
      },
    });
  }

  loadUsers() {
    this.apiService.getUsers().subscribe({
      next: (response) => {
        this.users = response.data;
        console.log('✅ Utilisateurs chargés:', this.users);
      },
      error: (err) => {
        console.error('❌ Erreur:', err);
      },
    });
  }
}
