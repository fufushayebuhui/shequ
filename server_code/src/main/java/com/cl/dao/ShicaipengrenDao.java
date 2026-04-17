package com.cl.dao;

import com.cl.entity.ShicaipengrenEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.ShicaipengrenView;


/**
 * 食材烹饪
 * 
 * @author 
 * @email 
 * @date 2024-01-03 15:53:37
 */
public interface ShicaipengrenDao extends BaseMapper<ShicaipengrenEntity> {
	
	List<ShicaipengrenView> selectListView(@Param("ew") Wrapper<ShicaipengrenEntity> wrapper);

	List<ShicaipengrenView> selectListView(Pagination page,@Param("ew") Wrapper<ShicaipengrenEntity> wrapper);
	
	ShicaipengrenView selectView(@Param("ew") Wrapper<ShicaipengrenEntity> wrapper);
	

}
