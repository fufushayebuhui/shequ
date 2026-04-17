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


import com.cl.dao.ShicaiweizhiDao;
import com.cl.entity.ShicaiweizhiEntity;
import com.cl.service.ShicaiweizhiService;
import com.cl.entity.view.ShicaiweizhiView;

@Service("shicaiweizhiService")
public class ShicaiweizhiServiceImpl extends ServiceImpl<ShicaiweizhiDao, ShicaiweizhiEntity> implements ShicaiweizhiService {
	
	
    @Override
    public PageUtils queryPage(Map<String, Object> params) {
        Page<ShicaiweizhiEntity> page = this.selectPage(
                new Query<ShicaiweizhiEntity>(params).getPage(),
                new EntityWrapper<ShicaiweizhiEntity>()
        );
        return new PageUtils(page);
    }
    
    @Override
	public PageUtils queryPage(Map<String, Object> params, Wrapper<ShicaiweizhiEntity> wrapper) {
		  Page<ShicaiweizhiView> page =new Query<ShicaiweizhiView>(params).getPage();
	        page.setRecords(baseMapper.selectListView(page,wrapper));
	    	PageUtils pageUtil = new PageUtils(page);
	    	return pageUtil;
 	}
    
	@Override
	public List<ShicaiweizhiView> selectListView(Wrapper<ShicaiweizhiEntity> wrapper) {
		return baseMapper.selectListView(wrapper);
	}

	@Override
	public ShicaiweizhiView selectView(Wrapper<ShicaiweizhiEntity> wrapper) {
		return baseMapper.selectView(wrapper);
	}


}
