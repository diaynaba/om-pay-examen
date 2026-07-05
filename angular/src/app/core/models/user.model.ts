export interface UserDto {
  id: number;
  fullname: string;
  phone: string;
  balance: number;
}

export interface AuthResponse {
  success: boolean;
  message: string;
  user: UserDto;
  token?: string;
}
