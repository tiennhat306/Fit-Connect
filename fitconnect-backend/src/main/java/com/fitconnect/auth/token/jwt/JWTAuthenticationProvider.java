package com.fitconnect.auth.token.jwt;

import com.fitconnect.auth.token.BearerAuthenticationToken;
import com.fitconnect.auth.token.InvalidBearerTokenException;
import com.fitconnect.persistence.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.authentication.AuthenticationProvider;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.AuthenticationException;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;

import java.util.ArrayList;
import java.util.List;

@RequiredArgsConstructor
public class JWTAuthenticationProvider implements AuthenticationProvider {
    private final JWTProcessor jwtProcessor;
    private final UserRepository userRepository;

    @Override
    public Authentication authenticate(Authentication authentication) throws AuthenticationException {
        try {
            String token = (String) authentication.getCredentials();
            VerifiedJWT verifiedJWT = jwtProcessor.getVerifiedJWT(token);
            String email = verifiedJWT.getUsername();

            boolean isValidUser = userRepository.existsAndEnabledByEmail(email);
            if (!isValidUser) {
                throw new InvalidJWTException("Invalid user");
            }

            List<GrantedAuthority> authorities = getAuthorities(verifiedJWT);

            return new JWTAuthenticationToken(verifiedJWT, authorities);
        }catch (InvalidJWTException e) {
            throw new InvalidBearerTokenException(e.getMessage());
        }
    }

    @Override
    public boolean supports(Class<?> authentication) {
        return BearerAuthenticationToken.class.isAssignableFrom(authentication);
    }

    private List<GrantedAuthority> getAuthorities(VerifiedJWT verifiedJWT) {
        List<String> authoritiesClaim = verifiedJWT.getListClaim("scp", String.class)
                .orElse(new ArrayList<>());

        List<GrantedAuthority> authorities = new ArrayList<>();
        authoritiesClaim.forEach(authority ->
                authorities.add(new SimpleGrantedAuthority(authority)));

        return authorities;
    }
}
