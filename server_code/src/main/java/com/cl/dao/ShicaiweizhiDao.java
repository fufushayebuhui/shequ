package com.cl.dao;

import com.cl.entity.ShicaiweizhiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.ShicaiweizhiView;


/**
 * 食材位置
 * 
 * @author 
 * @email 
 * @date 2024-01-03 15:53:38
 */
public interface ShicaiweizhiDao extends BaseMapper<ShicaiweizhiEntity> {
	
	List<ShicaiweizhiView> selectListView(@Param("ew") Wrapper<ShicaiweizhiEntity> wrapper);

	List<ShicaiweizhiView> selectListView(Pagination page,@Param("ew") Wrapper<ShicaiweizhiEntity> wrapper);
	
	ShicaiweizhiView selectView(@Param("ew") Wrapper<ShicaiweizhiEntity> wrapper);
	

}
