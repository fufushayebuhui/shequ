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

import com.cl.entity.ShicaipengrenEntity;
import com.cl.entity.view.ShicaipengrenView;

import com.cl.service.ShicaipengrenService;
import com.cl.service.TokenService;
import com.cl.utils.PageUtils;
import com.cl.utils.R;
import com.cl.utils.MD5Util;
import com.cl.utils.MPUtil;
import com.cl.utils.CommonUtil;
import java.io.IOException;

/**
 * 食材烹饪
 * 后端接口
 * @author 
 * @email 
 * @date 2024-01-03 15:53:37
 */
@RestController
@RequestMapping("/shicaipengren")
public class ShicaipengrenController {
    @Autowired
    private ShicaipengrenService shicaipengrenService;



    


    /**
     * 后端列表
     */
    @RequestMapping("/page")
    public R page(@RequestParam Map<String, Object> params,ShicaipengrenEntity shicaipengren,
		HttpServletRequest request){
		String tableName = request.getSession().getAttribute("tableName").toString();
		if(tableName.equals("yonghu")) {
			shicaipengren.setYonghuzhanghao((String)request.getSession().getAttribute("username"));
		}
        EntityWrapper<ShicaipengrenEntity> ew = new EntityWrapper<ShicaipengrenEntity>();

		PageUtils page = shicaipengrenService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, shicaipengren), params), params));

        return R.ok().put("data", page);
    }
    
    /**
     * 前端列表
     */
	@IgnoreAuth
    @RequestMapping("/list")
    public R list(@RequestParam Map<String, Object> params,ShicaipengrenEntity shicaipengren, 
		HttpServletRequest request){
        EntityWrapper<ShicaipengrenEntity> ew = new EntityWrapper<ShicaipengrenEntity>();

		PageUtils page = shicaipengrenService.queryPage(params, MPUtil.sort(MPUtil.between(MPUtil.likeOrEq(ew, shicaipengren), params), params));
        return R.ok().put("data", page);
    }

	/**
     * 列表
     */
    @RequestMapping("/lists")
    public R list( ShicaipengrenEntity shicaipengren){
       	EntityWrapper<ShicaipengrenEntity> ew = new EntityWrapper<ShicaipengrenEntity>();
      	ew.allEq(MPUtil.allEQMapPre( shicaipengren, "shicaipengren")); 
        return R.ok().put("data", shicaipengrenService.selectListView(ew));
    }

	 /**
     * 查询
     */
    @RequestMapping("/query")
    public R query(ShicaipengrenEntity shicaipengren){
        EntityWrapper< ShicaipengrenEntity> ew = new EntityWrapper< ShicaipengrenEntity>();
 		ew.allEq(MPUtil.allEQMapPre( shicaipengren, "shicaipengren")); 
		ShicaipengrenView shicaipengrenView =  shicaipengrenService.selectView(ew);
		return R.ok("查询食材烹饪成功").put("data", shicaipengrenView);
    }
	
    /**
     * 后端详情
     */
    @RequestMapping("/info/{id}")
    public R info(@PathVariable("id") Long id){
        ShicaipengrenEntity shicaipengren = shicaipengrenService.selectById(id);
        return R.ok().put("data", shicaipengren);
    }

    /**
     * 前端详情
     */
	@IgnoreAuth
    @RequestMapping("/detail/{id}")
    public R detail(@PathVariable("id") Long id){
        ShicaipengrenEntity shicaipengren = shicaipengrenService.selectById(id);
        return R.ok().put("data", shicaipengren);
    }
    



    /**
     * 后端保存
     */
    @RequestMapping("/save")
    public R save(@RequestBody ShicaipengrenEntity shicaipengren, HttpServletRequest request){
    	shicaipengren.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(shicaipengren);
        shicaipengrenService.insert(shicaipengren);
        return R.ok();
    }
    
    /**
     * 前端保存
     */
    @RequestMapping("/add")
    public R add(@RequestBody ShicaipengrenEntity shicaipengren, HttpServletRequest request){
    	shicaipengren.setId(new Date().getTime()+new Double(Math.floor(Math.random()*1000)).longValue());
    	//ValidatorUtils.validateEntity(shicaipengren);
        shicaipengrenService.insert(shicaipengren);
        return R.ok();
    }



    /**
     * 修改
     */
    @RequestMapping("/update")
    @Transactional
    public R update(@RequestBody ShicaipengrenEntity shicaipengren, HttpServletRequest request){
        //ValidatorUtils.validateEntity(shicaipengren);
        shicaipengrenService.updateById(shicaipengren);//全部更新
        return R.ok();
    }



    

    /**
     * 删除
     */
    @RequestMapping("/delete")
    public R delete(@RequestBody Long[] ids){
        shicaipengrenService.deleteBatchIds(Arrays.asList(ids));
        return R.ok();
    }
    
	








}
