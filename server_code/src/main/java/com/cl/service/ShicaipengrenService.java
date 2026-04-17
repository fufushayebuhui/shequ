package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.ShicaipengrenEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.ShicaipengrenView;


/**
 * 食材烹饪
 *
 * @author 
 * @email 
 * @date 2024-01-03 15:53:37
 */
public interface ShicaipengrenService extends IService<ShicaipengrenEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<ShicaipengrenView> selectListView(Wrapper<ShicaipengrenEntity> wrapper);
   	
   	ShicaipengrenView selectView(@Param("ew") Wrapper<ShicaipengrenEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<ShicaipengrenEntity> wrapper);
   	

}

