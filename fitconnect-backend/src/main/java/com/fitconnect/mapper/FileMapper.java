package com.fitconnect.mapper;

import com.fitconnect.persistence.domain.entity.FileEntity;
import com.fitconnect.upload.cloud.dto.FileRspnDto;
import org.mapstruct.Mapper;

@Mapper(componentModel = "spring")
public interface FileMapper {
    FileRspnDto toFileRspnDto(FileEntity fileEntity);
}
