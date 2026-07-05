package sn.ism.orangemoney.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import sn.ism.orangemoney.dto.AuthResponse;
import sn.ism.orangemoney.entity.User;
import sn.ism.orangemoney.exception.BusinessException;
import sn.ism.orangemoney.mapper.UserMapper;
import sn.ism.orangemoney.repository.UserRepository;

import java.util.Base64;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class AuthService {

    private final UserRepository userRepository;

    public AuthResponse login(String phone) {
        User user = userRepository.findByPhone(phone)
                .orElseThrow(() -> new BusinessException("Numéro non reconnu"));

        return AuthResponse.builder()
                .success(true)
                .message("SMS d'authentification vérifié !")
                .user(UserMapper.toDto(user))
                .build();
    }

    public AuthResponse verifyPin(String phone, String pin) {
        User user = userRepository.findByPhone(phone)
                .orElseThrow(() -> new BusinessException("Numéro non reconnu"));

        if (!user.getPin().equals(pin)) {
            throw new BusinessException("Code secret incorrect");
        }

        String token = Base64.getEncoder().encodeToString(
                (user.getPhone() + ":" + UUID.randomUUID()).getBytes());

        return AuthResponse.builder()
                .success(true)
                .message("Connexion réussie")
                .user(UserMapper.toDto(user))
                .token(token)
                .build();
    }
}
