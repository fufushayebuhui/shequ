const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '食材百科管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'食材百科',
							url:'/index/shicaibaikeList'
						},
					]
				},
				{
					name: '食谱信息管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'食谱信息',
							url:'/index/shipuxinxiList'
						},
					]
				},
				{
					name: '新闻资讯管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'食品资讯',
							url:'/index/newsList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "健康饮食管理系统"
        } 
    }
}
export default config
