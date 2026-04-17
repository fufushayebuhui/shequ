package com.cl.dao;

import com.cl.entity.ShipuxinxiEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.ShipuxinxiView;


/**
 * 食谱信息
 * 
 * @author 
 * @email 
 * @date 2024-01-03 15:53:37
 */
public interface ShipuxinxiDao extends BaseMapper<ShipuxinxiEntity> {
	
	List<ShipuxinxiView> selectListView(@Param("ew") Wrapper<ShipuxinxiEntity> wrapper);

	List<ShipuxinxiView> selectListView(Pagination page,@Param("ew") Wrapper<ShipuxinxiEntity> wrapper);
	
	ShipuxinxiView selectView(@Param("ew") Wrapper<ShipuxinxiEntity> wrapper);
	

}
