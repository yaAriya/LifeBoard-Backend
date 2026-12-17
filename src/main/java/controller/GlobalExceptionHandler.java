package controller;

import exception.CardServiceException;
import exception.InvalidEntityException;
import exception.NotFoundException;
import exception.UserServiceException;
import org.hibernate.HibernateException;
import org.hibernate.exception.ConstraintViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.BindException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;

@ControllerAdvice
public class GlobalExceptionHandler {
    @ExceptionHandler({CardServiceException.class, UserServiceException.class})
    public ResponseEntity<String> handleServiceException(Exception ex) {
        Throwable cause = meaningfulCause(ex);
        if (cause instanceof ConstraintViolationException) {
            return error(HttpStatus.CONFLICT, "Conflicting data");
        }
        if (cause instanceof NotFoundException) {
            return error(HttpStatus.NOT_FOUND, "Not found");
        }
        if (cause instanceof InvalidEntityException || cause instanceof IllegalArgumentException) {
            return error(HttpStatus.BAD_REQUEST, "Invalid data");
        }
        if (cause instanceof HibernateException) {
            return error(HttpStatus.SERVICE_UNAVAILABLE, "Storage is unavailable");
        }
        return error(HttpStatus.INTERNAL_SERVER_ERROR, "Internal server error");
    }

    @ExceptionHandler(HibernateException.class)
    public ResponseEntity<String> handleHibernateException(HibernateException ex) {
        if (ex instanceof ConstraintViolationException) {
            return error(HttpStatus.CONFLICT, "Conflicting data");
        }
        return error(HttpStatus.SERVICE_UNAVAILABLE, "Storage is unavailable");
    }

    @ExceptionHandler({MethodArgumentTypeMismatchException.class, BindException.class,
            MethodArgumentNotValidException.class})
    public ResponseEntity<String> handleBadRequest(Exception ex) {
        return error(HttpStatus.BAD_REQUEST, "Invalid request");
    }

    private static Throwable meaningfulCause(Throwable throwable) {
        Throwable cause = throwable;
        while (cause.getCause() != null
                && !(cause instanceof NotFoundException)
                && !(cause instanceof InvalidEntityException)
                && !(cause instanceof IllegalArgumentException)
                && !(cause instanceof HibernateException)) {
            cause = cause.getCause();
        }
        return cause;
    }

    private static ResponseEntity<String> error(HttpStatus status, String message) {
        return ResponseEntity.status(status)
                .contentType(MediaType.TEXT_PLAIN)
                .body(message);
    }
}
