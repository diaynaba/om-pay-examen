import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { PaymentRequest, TransactionDto } from '../models/transaction.model';

const API_URL = 'http://localhost:8080/api/payments';

@Injectable({ providedIn: 'root' })
export class PaymentService {
  constructor(private http: HttpClient) {}

  pay(request: PaymentRequest): Observable<TransactionDto> {
    return this.http.post<TransactionDto>(API_URL, request);
  }
}
