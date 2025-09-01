package com.fitconnect.common.exception.errorresponse;

public class NotFoundException extends RuntimeException{
    public NotFoundException(String message) {
        super(message);
    }
}
