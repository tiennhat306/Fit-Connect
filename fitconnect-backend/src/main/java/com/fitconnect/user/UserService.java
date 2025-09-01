package com.fitconnect.user;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.persistence.domain.dto.account.user.*;
import com.fitconnect.persistence.domain.dto.auth.BasicInfoDto;
import com.fitconnect.upload.cloud.dto.FileRspnDto;

public interface UserService {
    int getUserIdByEmailOrUsername(String emailOrUsername);

    boolean isUserExists(String emailOrUsername);

    void changePassword(int userId, ChgPasswordRqstDto chgPasswordRqstDto);

    UserDetailRspnDto getUserDetail(int userId);

    void updateBasicInfo(int userId, UserBasicInfoUpdateRqstDto userBasicInfoUpdateRqstDto);

    void updateDetail(int userId, UserDetailUpdateRqstDto userDetailUpdateRqstDto);

    void updateAvatar(int userId, FileRspnDto uploadedFile);

    void unactivated(int userId);

    BasicInfoDto getUserBasicInfo(String emailOrUsername);

    UserPublicInfoRspnDto getUserPublicInfo(int userId);

    PageDto<UserSearchRspnDto> searchUsers(String userSearch, int page);


    void updateEmail(int userId, String email);
}
