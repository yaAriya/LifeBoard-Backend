package controller;

import exception.UserServiceException;
import mapper.UserFormMapper;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import service.UserService;

@Controller
@RequestMapping("/users")
public class UserController {
    private final UserService userService;
    private final UserFormMapper userFormMapper;

    public UserController(UserService userService, UserFormMapper userFormMapper) {
        this.userService = userService;
        this.userFormMapper = userFormMapper;
    }

    @GetMapping
    public String readAll(Model model) throws UserServiceException {
        model.addAttribute("users", userService.readAll());
        return "users";
    }

    @PostMapping
    public String add(@ModelAttribute UserForm form) throws UserServiceException {
        userService.add(userFormMapper.toNewUser(form));
        return "redirect:/users";
    }

    @GetMapping("/{id}")
    public String read(@PathVariable Long id, Model model) throws UserServiceException {
        model.addAttribute("user", userService.read(id));
        return "user";
    }

    @PostMapping("/{id}/update")
    public String update(@PathVariable Long id, @ModelAttribute UserForm form) throws UserServiceException {
        userService.update(userFormMapper.toUpdateUser(id, form));
        return "redirect:/users";
    }

    @PostMapping("/{id}/delete")
    public String delete(@PathVariable Long id) throws UserServiceException {
        userService.delete(id);
        return "redirect:/users";
    }
}
