package com.example.demo.headquarter.mapper;

import com.example.demo.headquarter.dto.employee.HeadEmployeeInsertDTO;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface HeadEmployeeMapper {

    int countStoreById(@Param("storeId") Integer storeId);

    int countEmployeeByLoginId(@Param("loginId") String loginId);

    int insertStoreAdminEmployee(HeadEmployeeInsertDTO employee);
}