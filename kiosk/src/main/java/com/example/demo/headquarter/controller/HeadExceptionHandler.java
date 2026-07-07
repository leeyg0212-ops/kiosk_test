package com.example.demo.headquarter.controller;

import com.example.demo.headquarter.dto.common.HeadApiResponse;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@RestControllerAdvice(basePackages = "com.example.demo.headquarter")
public class HeadExceptionHandler {

    @ExceptionHandler(IllegalArgumentException.class)
    public HeadApiResponse<Void> handleIllegalArgumentException(IllegalArgumentException e) {
        e.printStackTrace();
        return HeadApiResponse.fail(e.getMessage());
    }

    @ExceptionHandler(Exception.class)
    public HeadApiResponse<Void> handleException(Exception e) {
        e.printStackTrace();
        return HeadApiResponse.fail("오류 내용: " + e.getMessage());
    }
}