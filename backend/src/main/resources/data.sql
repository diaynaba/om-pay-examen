INSERT INTO users (id, fullname, phone, pin, balance) VALUES
  (1, 'Birane Baila Wane', '777669595', '1234', 150000.00)
ON CONFLICT (id) DO NOTHING;

INSERT INTO users (id, fullname, phone, pin, balance) VALUES
  (2, 'Awa Diop', '778888888', '1111', 85000.00)
ON CONFLICT (id) DO NOTHING;

INSERT INTO merchants (id, merchant_code, name, phone) VALUES
  (1, 'MCH001', 'Boutique Awa', '770000001')
ON CONFLICT (id) DO NOTHING;

INSERT INTO merchants (id, merchant_code, name, phone) VALUES
  (2, 'MCH002', 'Restaurant Teranga', '770000002')
ON CONFLICT (id) DO NOTHING;
