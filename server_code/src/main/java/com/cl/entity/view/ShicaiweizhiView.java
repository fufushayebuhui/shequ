package com.cl.entity.view;

import com.cl.entity.ShicaiweizhiEntity;

import com.baomidou.mybatisplus.annotations.TableName;
import org.apache.commons.beanutils.BeanUtils;
import java.lang.reflect.InvocationTargetException;
import java.math.BigDecimal;

import java.io.Serializable;
 

/**
 * 食材位置
 * 后端返回视图实体辅助类   
 * （通常后端关联的表或者自定义的字段需要返回使用）
 * @author 
 * @email 
 * @date 2024-01-03 15:53:38
 */
@TableName("shicaiweizhi")
public class ShicaiweizhiView  extends ShicaiweizhiEntity implements Serializable {
	private static final long serialVersionUID = 1L;

	public ShicaiweizhiView(){
	}
 
 	public ShicaiweizhiView(ShicaiweizhiEntity shicaiweizhiEntity){
 	try {
			BeanUtils.copyProperties(this, shicaiweizhiEntity);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
 		
	}

}
