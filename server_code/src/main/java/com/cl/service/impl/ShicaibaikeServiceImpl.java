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


import com.cl.dao.ShicaibaikeDao;
import com.cl.entity.ShicaibaikeEntity;
import com.cl.service.ShicaibaikeService;
import com.cl.entity.view.ShicaibaikeView;

@Service("shicaibaikeService")
public class ShicaibaikeServiceImpl extends ServiceImpl<ShicaibaikeDao, ShicaibaikeEntity> implements ShicaibaikeService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ShicaibaikeEntity> page = this.selectPage(
                new Query<ShicaibaikeEntity>(params).getPage(),
                new EntityWrapper<ShicaibaikeEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ShicaibaikeEntity> wrapper) {
		  Page<ShicaibaikeView> page =new Query<ShicaibaikeView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<ShicaibaikeView> selectListView(Wrapper<ShicaibaikeEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ShicaibaikeView selectView(Wrapper<ShicaibaikeEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
