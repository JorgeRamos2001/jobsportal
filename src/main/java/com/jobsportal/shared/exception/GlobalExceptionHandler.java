package com.jobsportal.shared.exception;

import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.context.request.WebRequest;

import java.time.LocalDateTime;
import java.util.HashMap;

@ControllerAdvice
@Slf4j
public class GlobalExceptionHandler {

    @ExceptionHandler(UnauthorizedActionException.class)
    public ResponseEntity<ExceptionResponse> handleUnauthorizedActionException(UnauthorizedActionException e, WebRequest request) {
        log.warn("Unauthorized Action Exception: {}", e.getMessage());
        return ResponseEntity
                .status(HttpStatus.UNAUTHORIZED)
                .body(new ExceptionResponse(
                        HttpStatus.UNAUTHORIZED.value(),
                        "UNAUTHORIZED_ACTION_EXCEPTION",
                        e.getMessage(),
                        request.getDescription(false),
                        LocalDateTime.now()
                ));
    }

    @ExceptionHandler(InvalidStateTransitionException.class)
    public ResponseEntity<ExceptionResponse> handleInvalidStateTransitionException(InvalidStateTransitionException e, WebRequest request) {
        log.warn("Invalid State Transition Exception: {}", e.getMessage());
        return ResponseEntity
                .status(HttpStatus.BAD_REQUEST)
                .body(new ExceptionResponse(
                        HttpStatus.BAD_REQUEST.value(),
                        "INVALID_STATE_TRANSITION_EXCEPTION",
                        e.getMessage(),
                        request.getDescription(false),
                        LocalDateTime.now()
                ));
    }

    @ExceptionHandler(DuplicateResourceException.class)
    public ResponseEntity<ExceptionResponse> handleDuplicateResourceException(DuplicateResourceException e, WebRequest request) {
        log.warn("Duplicate Resource Exception: {}", e.getMessage());
        return ResponseEntity
                .status(HttpStatus.CONFLICT)
                .body(new ExceptionResponse(
                        HttpStatus.CONFLICT.value(),
                        "DUPLICATE_RESOURCE_EXCEPTION",
                        e.getMessage(),
                        request.getDescription(false),
                        LocalDateTime.now()
                ));
    }

    @ExceptionHandler(BadRequestException.class)
    public ResponseEntity<ExceptionResponse> handleBadRequestException(BadRequestException e, WebRequest request) {
        log.warn("Bad Request Exception: {}", e.getMessage());
        return ResponseEntity
                .status(HttpStatus.BAD_REQUEST)
                .body(new ExceptionResponse(
                        HttpStatus.BAD_REQUEST.value(),
                        "BAD_REQUEST_EXCEPTION",
                        e.getMessage(),
                        request.getDescription(false),
                        LocalDateTime.now()
                ));
    }

    @ExceptionHandler(ResourceNotFoundException.class)
    public ResponseEntity<ExceptionResponse> handleResourceNotFoundException(ResourceNotFoundException e, WebRequest request) {
        log.warn("Resource Not Found Exception: {}", e.getMessage());
        return ResponseEntity
                .status(HttpStatus.NOT_FOUND)
                .body(new ExceptionResponse(
                        HttpStatus.NOT_FOUND.value(),
                        "RESOURCE_NOT_FOUND_EXCEPTION",
                        e.getMessage(),
                        request.getDescription(false),
                        LocalDateTime.now()
                ));
    }

    @ExceptionHandler(AccessDeniedException.class)
    public ResponseEntity<ExceptionResponse> handleAccessDeniedException(AccessDeniedException e, WebRequest request) {
        log.warn("Access Denied Exception: {}", e.getMessage());

        return ResponseEntity
                .status(HttpStatus.FORBIDDEN)
                .body(new  ExceptionResponse(
                        HttpStatus.FORBIDDEN.value(),
                        "ACCESS_DENIED_EXCEPTION",
                        "You do not have permission to access this resource.",
                        request.getDescription(false),
                        LocalDateTime.now()
                ));
    }

    @ExceptionHandler(BadCredentialsException.class)
    public ResponseEntity<ExceptionResponse> handleBadCredentialsException(BadCredentialsException e, WebRequest request) {
        log.warn("Bad Credentials Exception: {}", e.getMessage());

        return ResponseEntity
                .status(HttpStatus.UNAUTHORIZED)
                .body(new  ExceptionResponse(
                        HttpStatus.UNAUTHORIZED.value(),
                        "BAD_CREDENTIALS_EXCEPTION",
                        "Invalid username or password.",
                        request.getDescription(false),
                        LocalDateTime.now()
                ));
    }

    @ExceptionHandler(MethodArgumentNotValidException.class)
    public ResponseEntity<ExceptionResponse> handleMethodArgumentNotValidException(MethodArgumentNotValidException e, WebRequest request) {
        log.warn("Method Argument Not Valid Exception: {}", e.getMessage());

        HashMap<String, String> errors = new HashMap<>();
        e.getBindingResult().getFieldErrors().forEach(error -> errors.put(error.getField(), error.getDefaultMessage()));

        return ResponseEntity
                .status(HttpStatus.BAD_REQUEST)
                .body(new  ExceptionResponse(
                        HttpStatus.BAD_REQUEST.value(),
                        "VALIDATION_EXCEPTION",
                        errors,
                        request.getDescription(false),
                        LocalDateTime.now()
                ));
    }


    @ExceptionHandler(Exception.class)
    public ResponseEntity<ExceptionResponse> handleException(Exception ex, WebRequest request) {
        log.error("An unexpected error occurred while processing the request: {}", ex.getMessage());
        return ResponseEntity
                .status(HttpStatus.INTERNAL_SERVER_ERROR)
                .body(new ExceptionResponse(
                        HttpStatus.INTERNAL_SERVER_ERROR.value(),
                        "INTERNAL_SERVER_ERROR",
                        "An unexpected error occurred while processing the request. Please try later.",
                        request.getDescription(false),
                        LocalDateTime.now()
                ));
    }
}
