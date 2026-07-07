package com.example.demo.headquarter.mapper;

import com.example.demo.headquarter.dto.auth.HeadLoginEmployeeDTO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface HeadAuthMapper {

    HeadLoginEmployeeDTO findEmployeeByLoginId(@Param("loginId") String loginId);
}