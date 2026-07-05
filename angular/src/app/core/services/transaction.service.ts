import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { TransactionDto } from '../models/transaction.model';

const API_URL = 'http://localhost:8080/api/transactions';

@Injectable({ providedIn: 'root' })
export class TransactionService {
  constructor(private http: HttpClient) {}

  getHistory(phone: string): Observable<TransactionDto[]> {
    return this.http.get<TransactionDto[]>(`${API_URL}?phone=${phone}`);
  }
}
