package com.fitconnect.plan.user;

import org.asynchttpclient.*;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class HttpClientConfig {

    @Bean(destroyMethod = "close")
    public AsyncHttpClient asyncHttpClient() {
        DefaultAsyncHttpClientConfig config = new DefaultAsyncHttpClientConfig.Builder()
            .setConnectTimeout(5000)
            .setRequestTimeout(10000)
            .build();
        return new DefaultAsyncHttpClient(config);
    }
}
