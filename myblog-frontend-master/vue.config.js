module.exports = {
  publicPath: "./", // 构建好的文件输出到哪里
  chainWebpack: config => {
    config.when(
        process.env.NODE_ENV === 'production', config => {
          console.log('生产者模式')
          config.entry('app').clear().add('./src/main-prod.js')
          config.set('externals', {
            vue: 'Vue',
            vuex: "Vuex",
            marked: "marked",
            'vue-router': 'VueRouter',
            axios: 'axios',
            lodash: '_',
            echarts: 'echarts',
            nprogress: 'NProgress',
            prism: 'Prism',
          })
          config.plugin('html').tap(args => {
            args[0].isProd = true
            return args
          })
        })
    config.when(process.env.NODE_ENV === 'development', config => {
      console.log('开发者模式')
      config.entry('app').clear().add('./src/main-dev.js')
      config.plugin('html').tap(args => {
        args[0].isProd = false
        return args
      })
    })
  },
// vue.config.js
  devServer: {
    disableHostCheck: true,  // 这个很危险  目前是ngrok使用才配置的
    proxy: {
      // 配置以 /footer 为前缀的 API 请求
      '/hikari': {
        target: 'http://localhost:8090',  // 后端服务器地址
        changeOrigin: true,                // 如果后端服务器和前端不同源，需要设置为 true
        secure: false,                     // 如果是 https 的后端 API，设置为 true
        pathRewrite: {
          '^/hikari': '',                  // 重写路径，将 '/footer' 去掉
        },
        logLevel: 'debug'                  // 可选，设置日志级别为 debug，便于调试代理请求
      },
      '/images': {
        target: 'http://localhost:8090',  // 后端服务器地址
        changeOrigin: true,                // 如果后端服务器和前端不同源，需要设置为 true
        secure: false,                     // 如果是 https 的后端 API，设置为 true
        pathRewrite: {
          '^/images': '',                  // 重写路径，将 '/footer' 去掉
        },
        logLevel: 'debug'                  // 可选，设置日志级别为 debug，便于调试代理请求
      }
    }
  }

}