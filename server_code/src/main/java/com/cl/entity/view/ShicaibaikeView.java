package com.cl.entity.view;

import com.cl.entity.ShicaibaikeEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
 

/**
 * 食材百科
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-01-03 15:53:37
 */
@TableName("shicaibaike")
public class ShicaibaikeView  extends ShicaibaikeEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ShicaibaikeView(){
	}
 
 	public ShicaibaikeView(ShicaibaikeEntity shicaibaikeEntity){
 	try {
			BeanUtils.copyProperties(this, shicaibaikeEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}

}
