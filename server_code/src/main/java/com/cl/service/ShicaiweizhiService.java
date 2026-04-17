package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.ShicaiweizhiEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.ShicaiweizhiView;


/**
 * 食材位置
 *
 * @author 
 * @email 
 * @date 2024-01-03 15:53:38
 */
public interface ShicaiweizhiService extends IService<ShicaiweizhiEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ShicaiweizhiView> selectListView(Wrapper<ShicaiweizhiEntity> wrapper);
   	
   	ShicaiweizhiView selectView(@Param("ew") Wrapper<ShicaiweizhiEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<ShicaiweizhiEntity> wrapper);
   	

}

