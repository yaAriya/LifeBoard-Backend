package mapper;

import controller.UserForm;
import entity.User;
import exception.InvalidEntityException;
import exception.UserServiceException;
import org.springframework.stereotype.Component;

@Component
public class UserFormMapper {
    public User toNewUser(UserForm form) throws UserServiceException {
        if (form == null) {
            throw invalid("User form is required");
        }
        return fill(new User(), form);
    }

    public User toUpdateUser(Long id, UserForm form) throws UserServiceException {
        if (id == null || id <= 0) {
            throw invalid("Valid user id is required");
        }
        if (form == null) {
            throw invalid("User form is required");
        }
        User user = fill(new User(), form);
        user.setId(id);
        return user;
    }

    private static User fill(User user, UserForm form) {
        user.setName(form.getName());
        user.setAge(form.getAge());
        user.setEmail(form.getEmail());
        user.setPassword(form.getPassword());
        user.setTheme(form.getTheme());
        user.setLanguage(form.getLanguage());
        user.setTimezone(form.getTimezone());
        return user;
    }

    private static UserServiceException invalid(String message) {
        return new UserServiceException(new InvalidEntityException(message));
    }
}
