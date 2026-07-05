package sn.ism.orangemoney.mapper;

import sn.ism.orangemoney.dto.UserDto;
import sn.ism.orangemoney.entity.User;

public class UserMapper {
    public static UserDto toDto(User user) {
        return UserDto.builder()
                .id(user.getId())
                .fullname(user.getFullname())
                .phone(user.getPhone())
                .balance(user.getBalance())
                .build();
    }
}
