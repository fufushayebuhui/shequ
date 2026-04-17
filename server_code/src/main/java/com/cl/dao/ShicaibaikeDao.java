package com.cl.dao;

import com.cl.entity.ShicaibaikeEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.ShicaibaikeView;


/**
 * 食材百科
 * 
 * @author 
 * @email 
 * @date 2024-01-03 15:53:37
 */
public interface ShicaibaikeDao extends BaseMapper<ShicaibaikeEntity> {
	
	List<ShicaibaikeView> selectListView(@Param("ew") Wrapper<ShicaibaikeEntity> wrapper);

	List<ShicaibaikeView> selectListView(Pagination page,@Param("ew") Wrapper<ShicaibaikeEntity> wrapper);
	
	ShicaibaikeView selectView(@Param("ew") Wrapper<ShicaibaikeEntity> wrapper);
	

}
