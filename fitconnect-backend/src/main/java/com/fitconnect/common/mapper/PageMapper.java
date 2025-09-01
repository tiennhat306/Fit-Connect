package com.fitconnect.common.mapper;

import com.fitconnect.common.paging.PageDto;
import com.fitconnect.common.paging.PaginationDto;
import org.springframework.data.domain.Page;
import org.springframework.stereotype.Component;

import java.util.List;
@Component
public class PageMapper {
    public <T> PageDto<T> toPageDto(Page<T> page){
        List<T> data = page.getContent();
        PaginationDto paginationDto = PaginationDto.builder()
                .currentPage(page.getNumber() + 1)
                .totalPages(page.getTotalPages())
                .totalItems((int)page.getTotalElements())
                .itemsPerPage(page.getSize())
                .build();
        return new PageDto<>(data, paginationDto);
    }
}
