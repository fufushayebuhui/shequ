package com.cl.service.impl;

import org.springframework.stereotype.Service;
import java.util.Map;
import java.util.List;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.plugins.Page;
import com.baomidou.mybatisplus.service.impl.ServiceImpl;
import com.cl.utils.PageUtils;
import com.cl.utils.Query;


import com.cl.dao.ShicaipengrenDao;
import com.cl.entity.ShicaipengrenEntity;
import com.cl.service.ShicaipengrenService;
import com.cl.entity.view.ShicaipengrenView;

@Service("shicaipengrenService")
public class ShicaipengrenServiceImpl extends ServiceImpl<ShicaipengrenDao, ShicaipengrenEntity> implements ShicaipengrenService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ShicaipengrenEntity> page = this.selectPage(
                new Query<ShicaipengrenEntity>(params).getPage(),
                new EntityWrapper<ShicaipengrenEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ShicaipengrenEntity> wrapper) {
		  Page<ShicaipengrenView> page =new Query<ShicaipengrenView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<ShicaipengrenView> selectListView(Wrapper<ShicaipengrenEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ShicaipengrenView selectView(Wrapper<ShicaipengrenEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
