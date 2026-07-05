package sn.ism.orangemoney.service;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import sn.ism.orangemoney.dto.UserDto;
import sn.ism.orangemoney.exception.BusinessException;
import sn.ism.orangemoney.mapper.UserMapper;
import sn.ism.orangemoney.repository.UserRepository;

@Service
@RequiredArgsConstructor
public class UserService {

    private final UserRepository userRepository;

    public UserDto getByPhone(String phone) {
        return userRepository.findByPhone(phone)
                .map(UserMapper::toDto)
                .orElseThrow(() -> new BusinessException("Utilisateur introuvable"));
    }
}
