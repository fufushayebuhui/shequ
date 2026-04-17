package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.ShipuxinxiEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.ShipuxinxiView;


/**
 * 食谱信息
 *
 * @author 
 * @email 
 * @date 2024-01-03 15:53:37
 */
public interface ShipuxinxiService extends IService<ShipuxinxiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ShipuxinxiView> selectListView(Wrapper<ShipuxinxiEntity> wrapper);
   	
   	ShipuxinxiView selectView(@Param("ew") Wrapper<ShipuxinxiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<ShipuxinxiEntity> wrapper);
   	

}

