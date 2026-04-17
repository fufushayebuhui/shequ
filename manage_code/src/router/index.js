	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import news from '@/views/news/list'
	import shicaipengren from '@/views/shicaipengren/list'
	import shipuxinxi from '@/views/shipuxinxi/list'
	import yonghu from '@/views/yonghu/list'
	import shicaibaike from '@/views/shicaibaike/list'
	import shicaiweizhi from '@/views/shicaiweizhi/list'
	import config from '@/views/config/list'
	import users from '@/views/users/list'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/news',
			name: '食品资讯',
			component: news
		}
		,{
			path: '/shicaipengren',
			name: '食材烹饪',
			component: shicaipengren
		}
		,{
			path: '/shipuxinxi',
			name: '食谱信息',
			component: shipuxinxi
		}
		,{
			path: '/yonghu',
			name: '用户',
			component: yonghu
		}
		,{
			path: '/shicaibaike',
			name: '食材百科',
			component: shicaibaike
		}
		,{
			path: '/shicaiweizhi',
			name: '食材位置',
			component: shicaiweizhi
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/users',
			name: '管理员',
			component: users
		}
		]
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
