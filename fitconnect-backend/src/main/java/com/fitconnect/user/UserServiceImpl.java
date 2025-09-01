package com.fitconnect.user;

import com.fitconnect.common.constants.PaginationLimitConstants;
import com.fitconnect.common.exception.auth.InvalidLoginCredentialsException;
import com.fitconnect.common.exception.errorresponse.NotFoundException;
import com.fitconnect.common.mapper.PageMapper;
import com.fitconnect.common.paging.PageDto;
import com.fitconnect.mapper.UserMapper;
import com.fitconnect.persistence.domain.dto.account.user.*;
import com.fitconnect.persistence.domain.dto.auth.BasicInfoDto;
import com.fitconnect.persistence.domain.entity.FileEntity;
import com.fitconnect.persistence.domain.entity.UserEntity;
import com.fitconnect.persistence.repository.FileRepository;
import com.fitconnect.persistence.repository.UserRepository;
import com.fitconnect.upload.cloud.StorageExecutorService;
import com.fitconnect.upload.cloud.dto.FileRspnDto;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

@Service
@RequiredArgsConstructor
public class UserServiceImpl implements UserService {
    private final UserRepository userRepository;
    private final UserMapper userMapper;
    private final PasswordEncoder passwordEncoder;
    private final FileRepository fileRepository;
    private final StorageExecutorService storageExecutorService;
    private final PageMapper pageMapper;

    @Override
    public int getUserIdByEmailOrUsername(String email) {
        return userRepository
                .findByEmail(email)
                .orElseThrow(() -> new NotFoundException("User with email not found"))
                .getId();
    }

    @Override
    public boolean isUserExists(String email) {
        return userRepository.existsByEmail(email);
    }

    @Override
    public void changePassword(int userId, ChgPasswordRqstDto chgPasswordRqstDto) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new NotFoundException("User not found"));

        if (!passwordEncoder.matches(chgPasswordRqstDto.getOldPassword(), user.getPassword())) {
            throw new InvalidLoginCredentialsException("Old password is incorrect");
        }

        user.setPassword(passwordEncoder.encode(chgPasswordRqstDto.getNewPassword()));
        userRepository.save(user);
    }

    @Override
    public void updateEmail(int userId, String email) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new NotFoundException("User not found"));

        user.setEmail(email);

        userRepository.save(user);
    }

    @Override
    public UserDetailRspnDto getUserDetail(int userId) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new NotFoundException("User not found"));

        return userMapper.toUserDetailRspnDto(user);
    }

    @Override
    public void updateBasicInfo(int userId, UserBasicInfoUpdateRqstDto userBasicInfoUpdateRqstDto) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new NotFoundException("User not found"));

        user.setNickname(userBasicInfoUpdateRqstDto.getNickname());
        user.setFullName(userBasicInfoUpdateRqstDto.getFullName());

        userRepository.save(user);
    }

    @Override
    public void updateDetail(int userId, UserDetailUpdateRqstDto userDetailUpdateRqstDto) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new NotFoundException("User not found"));

        user.setGender(userDetailUpdateRqstDto.getGender());
        user.setPhoneNumber(userDetailUpdateRqstDto.getPhoneNumber());
        user.setBirthDate(userDetailUpdateRqstDto.getBirthDate());
        user.setAddress(userDetailUpdateRqstDto.getAddress());
        user.setSocialUrl(userDetailUpdateRqstDto.getSocialUrl());

        userRepository.save(user);
    }

    @Override
    public void updateAvatar(int userId, FileRspnDto uploadedFile) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new NotFoundException("User not found"));

        FileEntity newAvatar = FileEntity.builder()
                .id(uploadedFile.getId())
                .url(uploadedFile.getUrl())
                .build();

        if (user.getAvatar() != null) {
            storageExecutorService.deleteFile(user.getAvatar().getId());
            fileRepository.deleteById(user.getAvatar().getId());
        }

        user.setAvatar(newAvatar);

        userRepository.save(user);
    }

    @Override
    public void unactivated(int userId) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new NotFoundException("User not found"));

        user.setEnabled(false);

        userRepository.save(user);
    }

    @Override
    public BasicInfoDto getUserBasicInfo(String email) {
        UserEntity user = userRepository.findByEmail(email)
                .orElseThrow(() -> new NotFoundException("User not found"));

        return userMapper.toBasicInfoDto(user);
    }

    @Override
    public UserPublicInfoRspnDto getUserPublicInfo(int userId) {
        UserEntity user = userRepository.findById(userId)
                .orElseThrow(() -> new NotFoundException("User not found"));

        return userMapper.toUserPublicInfoRspnDto(user);
    }

    @Override
    public PageDto<UserSearchRspnDto> searchUsers(String userSearch, int page) {
        Pageable pageable = PageRequest.of(page - 1, PaginationLimitConstants.USER_SEARCH_LIMIT);

        Page<UserEntity> userEntities = userRepository.searchAllByNicknameContainingIgnoreCaseOrEmailContainingIgnoreCase(userSearch, userSearch, pageable);

        return pageMapper.toPageDto(userEntities.map(userMapper::toUserSearchRspnDto));
    }
}
