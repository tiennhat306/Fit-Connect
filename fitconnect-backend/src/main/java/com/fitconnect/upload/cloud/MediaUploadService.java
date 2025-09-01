package com.fitconnect.upload.cloud;

import com.fitconnect.upload.cloud.dto.FileUploadRqstDto;

import java.util.List;

public interface MediaUploadService<ID, T> {

    /**
     * Uploads file to cloud storage, file name is generated automatically
     */
    T uploadFile(FileUploadRqstDto fileUploadRqstDto);

    /**
     * @throws UploadFileNotFoundException if file not found
     */
    T getFileData(ID fileId);

    void deleteFile(ID fileId);

    void deleteFiles(List<ID> fileIds);
}
