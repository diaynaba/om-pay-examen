import { Injectable } from '@angular/core';
import { HttpClient } from '@angular/common/http';
import { Observable } from 'rxjs';
import { TransactionDto, TransferRequest } from '../models/transaction.model';

const API_URL = 'http://localhost:8080/api/transfers';

@Injectable({ providedIn: 'root' })
export class TransferService {
  constructor(private http: HttpClient) {}

  transfer(request: TransferRequest): Observable<TransactionDto> {
    return this.http.post<TransactionDto>(API_URL, request);
  }
}
