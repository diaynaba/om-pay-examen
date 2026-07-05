package sn.ism.orangemoney.controller;

import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;
import sn.ism.orangemoney.dto.UserDto;
import sn.ism.orangemoney.service.UserService;

@RestController
@RequestMapping("/api/users")
@RequiredArgsConstructor
public class UserController {

    private final UserService userService;

    @GetMapping("/{phone}")
    public UserDto getUser(@PathVariable String phone) {
        return userService.getByPhone(phone);
    }
}
