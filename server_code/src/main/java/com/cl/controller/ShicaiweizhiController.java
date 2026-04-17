package com.cl.controller;

import java.math.BigDecimal;
import java.text.SimpleDateFormat;
import java.text.ParseException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Calendar;
import java.util.Map;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Date;
import java.util.List;
import javax.servlet.http.HttpServletRequest;

import com.cl.utils.ValidatorUtils;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import com.baomidou.mybatisplus.mapper.EntityWrapper;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.cl.annotation.IgnoreAuth;

import com.cl.entity.ShicaiweizhiEntity;
import com.cl.entity.view.ShicaiweizhiView;

import com.cl.service.ShicaiweizhiService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MD5Util;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 食材位置
 * 后端接口
 * @author 
 * @email 
 * @date 2024-01-03 15:53:38
 */
@RestController
@RequestMapping("/shicaiweizhi")
public class ShicaiweizhiController {
    @Autowired
    private ShicaiweizhiService shicaiweizhiService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,ShicaiweizhiEntity shicaiweizhi,
		HttpServletRequest request){
        EntityWrapper<ShicaiweizhiEntity> ew = new EntityWrapper<ShicaiweizhiEntity>();

		PageUtils page = shicaiweizhiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, shicaiweizhi), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,ShicaiweizhiEntity shicaiweizhi, 
		HttpServletRequest request){
        EntityWrapper<ShicaiweizhiEntity> ew = new EntityWrapper<ShicaiweizhiEntity>();

		PageUtils page = shicaiweizhiService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, shicaiweizhi), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( ShicaiweizhiEntity shicaiweizhi){
       	EntityWrapper<ShicaiweizhiEntity> ew = new EntityWrapper<ShicaiweizhiEntity>();
      	ew.allEq(MPUtil.allEQMapPre( shicaiweizhi, "shicaiweizhi")); 
        return R.ok().put("data", shicaiweizhiService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(ShicaiweizhiEntity shicaiweizhi){
        EntityWrapper< ShicaiweizhiEntity> ew = new EntityWrapper< ShicaiweizhiEntity>();
 		ew.allEq(MPUtil.allEQMapPre( shicaiweizhi, "shicaiweizhi")); 
		ShicaiweizhiView shicaiweizhiView =  shicaiweizhiService.selectView(ew);
		return R.ok("查询食材位置成功").put("data", shicaiweizhiView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ShicaiweizhiEntity shicaiweizhi = shicaiweizhiService.selectById(id);
        return R.ok().put("data", shicaiweizhi);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ShicaiweizhiEntity shicaiweizhi = shicaiweizhiService.selectById(id);
        return R.ok().put("data", shicaiweizhi);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody ShicaiweizhiEntity shicaiweizhi, HttpServletRequest request){
    	shicaiweizhi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(shicaiweizhi);
        shicaiweizhiService.insert(shicaiweizhi);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody ShicaiweizhiEntity shicaiweizhi, HttpServletRequest request){
    	shicaiweizhi.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(shicaiweizhi);
        shicaiweizhiService.insert(shicaiweizhi);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody ShicaiweizhiEntity shicaiweizhi, HttpServletRequest request){
        //ValidatorUtils.validateEntity(shicaiweizhi);
        shicaiweizhiService.updateById(shicaiweizhi);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        shicaiweizhiService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
