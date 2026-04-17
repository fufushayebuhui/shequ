package com.cl.entity;

import com.baomidou.mybatisplus.annotations.TableId;
import com.baomidou.mybatisplus.annotations.TableName;
import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotEmpty;
import javax.validation.constraints.NotNull;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import java.lang.reflect.InvocationTargetException;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

import org.springframework.format.annotation.DateTimeFormat;
import com.fasterxml.jackson.annotation.JsonFormat;
import org.apache.commons.beanutils.BeanUtils;
import com.baomidou.mybatisplus.annotations.TableField;
import com.baomidou.mybatisplus.enums.FieldFill;
import com.baomidou.mybatisplus.enums.IdType;


/**
 * 食材烹饪
 * 数据库通用操作实体类（普通增删改查）
 * @author 
 * @email 
 * @date 2024-01-03 15:53:37
 */
@TableName("shicaipengren")
public class ShicaipengrenEntity<T> implements Serializable {
	private static final long serialVersionUID = 1L;


	public ShicaipengrenEntity() {
		
	}
	
	public ShicaipengrenEntity(T t) {
		try {
			BeanUtils.copyProperties(this, t);
		} catch (IllegalAccessException | InvocationTargetException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	/**
	 * 主键id
	 */
	@TableId
	private Long id;
	/**
	 * 食材名称
	 */
					
	private String shicaimingcheng;
	
	/**
	 * 食材图片
	 */
					
	private String shicaitupian;
	
	/**
	 * 食材位置
	 */
					
	private String shicaiweizhi;
	
	/**
	 * 需要数量
	 */
					
	private Integer shicaishuliang;
	
	/**
	 * 烹饪日期
	 */
				
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd")
	@DateTimeFormat 		
	private Date pengrenriqi;
	
	/**
	 * 用户账号
	 */
					
	private String yonghuzhanghao;
	
	/**
	 * 用户姓名
	 */
					
	private String yonghuxingming;
	
	
	@JsonFormat(locale="zh", timezone="GMT+8", pattern="yyyy-MM-dd HH:mm:ss")
	@DateTimeFormat
	private Date addtime;

	public Date getAddtime() {
		return addtime;
	}
	public void setAddtime(Date addtime) {
		this.addtime = addtime;
	}

	public Long getId() {
		return id;
	}

	public void setId(Long id) {
		this.id = id;
	}
	/**
	 * 设置：食材名称
	 */
	public void setShicaimingcheng(String shicaimingcheng) {
		this.shicaimingcheng = shicaimingcheng;
	}
	/**
	 * 获取：食材名称
	 */
	public String getShicaimingcheng() {
		return shicaimingcheng;
	}
	/**
	 * 设置：食材图片
	 */
	public void setShicaitupian(String shicaitupian) {
		this.shicaitupian = shicaitupian;
	}
	/**
	 * 获取：食材图片
	 */
	public String getShicaitupian() {
		return shicaitupian;
	}
	/**
	 * 设置：食材位置
	 */
	public void setShicaiweizhi(String shicaiweizhi) {
		this.shicaiweizhi = shicaiweizhi;
	}
	/**
	 * 获取：食材位置
	 */
	public String getShicaiweizhi() {
		return shicaiweizhi;
	}
	/**
	 * 设置：需要数量
	 */
	public void setShicaishuliang(Integer shicaishuliang) {
		this.shicaishuliang = shicaishuliang;
	}
	/**
	 * 获取：需要数量
	 */
	public Integer getShicaishuliang() {
		return shicaishuliang;
	}
	/**
	 * 设置：烹饪日期
	 */
	public void setPengrenriqi(Date pengrenriqi) {
		this.pengrenriqi = pengrenriqi;
	}
	/**
	 * 获取：烹饪日期
	 */
	public Date getPengrenriqi() {
		return pengrenriqi;
	}
	/**
	 * 设置：用户账号
	 */
	public void setYonghuzhanghao(String yonghuzhanghao) {
		this.yonghuzhanghao = yonghuzhanghao;
	}
	/**
	 * 获取：用户账号
	 */
	public String getYonghuzhanghao() {
		return yonghuzhanghao;
	}
	/**
	 * 设置：用户姓名
	 */
	public void setYonghuxingming(String yonghuxingming) {
		this.yonghuxingming = yonghuxingming;
	}
	/**
	 * 获取：用户姓名
	 */
	public String getYonghuxingming() {
		return yonghuxingming;
	}

}
