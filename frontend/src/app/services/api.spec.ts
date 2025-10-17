import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';

export interface User {
  id: number;
  name: string;
  email: string;
  role: string;
}

export interface ApiResponse {
  success: boolean;
  data: User[];
}

export interface HealthResponse {
  status: string;
  message: string;
  timestamp: string;
}

@Injectable({
  providedIn: 'root',
})
export class ApiService {
  // URL du backend (local pour dev, sera changée pour AWS)
  private apiUrl = 'http://localhost:3000/api';

  constructor(private http: HttpClient) {}

  // Vérifier si le backend fonctionne
  getHealth(): Observable<HealthResponse> {
    return this.http.get<HealthResponse>(`${this.apiUrl}/health`);
  }

  // Récupérer la liste des utilisateurs
  getUsers(): Observable<ApiResponse> {
    return this.http.get<ApiResponse>(`${this.apiUrl}/users`);
  }
}
