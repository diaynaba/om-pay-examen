export interface TransactionDto {
  id: number;
  type: 'TRANSFER' | 'PAYMENT';
  sender: string;
  receiver: string;
  amount: number;
  createdAt: string;
}

export interface TransferRequest {
  senderPhone: string;
  receiverPhone: string;
  amount: number;
}

export interface PaymentRequest {
  payerPhone: string;
  merchantCode: string;
  amount: number;
}
