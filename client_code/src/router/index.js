import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import yonghuList from '@/views/pages/yonghu/list'
import yonghuDetail from '@/views/pages/yonghu/formModel'
import yonghuAdd from '@/views/pages/yonghu/formAdd'
import yonghuRegister from '@/views/pages/yonghu/register'
import yonghuCenter from '@/views/pages/yonghu/center'
import shicaibaikeList from '@/views/pages/shicaibaike/list'
import shicaibaikeDetail from '@/views/pages/shicaibaike/formModel'
import shicaibaikeAdd from '@/views/pages/shicaibaike/formAdd'
import shipuxinxiList from '@/views/pages/shipuxinxi/list'
import shipuxinxiDetail from '@/views/pages/shipuxinxi/formModel'
import shipuxinxiAdd from '@/views/pages/shipuxinxi/formAdd'
import shicaipengrenList from '@/views/pages/shicaipengren/list'
import shicaipengrenDetail from '@/views/pages/shicaipengren/formModel'
import shicaipengrenAdd from '@/views/pages/shicaipengren/formAdd'
import newsList from '@/views/pages/news/list'
import shicaiweizhiList from '@/views/pages/shicaiweizhi/list'
import shicaiweizhiDetail from '@/views/pages/shicaiweizhi/formModel'
import shicaiweizhiAdd from '@/views/pages/shicaiweizhi/formAdd'
import menuList from '@/views/pages/menu/list'
import menuDetail from '@/views/pages/menu/formModel'
import menuAdd from '@/views/pages/menu/formAdd'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'yonghuList',
			component: yonghuList
		}, {
			path: 'yonghuDetail',
			component: yonghuDetail
		}, {
			path: 'yonghuAdd',
			component: yonghuAdd
		}
		, {
			path: 'yonghuCenter',
			component: yonghuCenter
		}
		, {
			path: 'shicaibaikeList',
			component: shicaibaikeList
		}, {
			path: 'shicaibaikeDetail',
			component: shicaibaikeDetail
		}, {
			path: 'shicaibaikeAdd',
			component: shicaibaikeAdd
		}
		, {
			path: 'shipuxinxiList',
			component: shipuxinxiList
		}, {
			path: 'shipuxinxiDetail',
			component: shipuxinxiDetail
		}, {
			path: 'shipuxinxiAdd',
			component: shipuxinxiAdd
		}
		, {
			path: 'shicaipengrenList',
			component: shicaipengrenList
		}, {
			path: 'shicaipengrenDetail',
			component: shicaipengrenDetail
		}, {
			path: 'shicaipengrenAdd',
			component: shicaipengrenAdd
		}
		, {
			path: 'newsList',
			component: newsList
		}
		, {
			path: 'shicaiweizhiList',
			component: shicaiweizhiList
		}, {
			path: 'shicaiweizhiDetail',
			component: shicaiweizhiDetail
		}, {
			path: 'shicaiweizhiAdd',
			component: shicaiweizhiAdd
		}
		, {
			path: 'menuList',
			component: menuList
		}, {
			path: 'menuDetail',
			component: menuDetail
		}, {
			path: 'menuAdd',
			component: menuAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/yonghuRegister',
		component: yonghuRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
