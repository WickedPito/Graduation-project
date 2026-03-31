package com.wst;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.web.multipart.commons.CommonsMultipartResolver;
import org.springframework.web.servlet.config.annotation.EnableWebMvc;
import org.springframework.web.servlet.config.annotation.ResourceHandlerRegistry;
import org.springframework.web.servlet.config.annotation.WebMvcConfigurerAdapter;
import org.springframework.web.servlet.view.InternalResourceViewResolver;
import org.springframework.web.servlet.view.JstlView;


@Configuration
@ComponentScan
//springmvc
@EnableWebMvc
public class WebMvcConfig extends WebMvcConfigurerAdapter {

    
	 @Override
    public void addResourceHandlers(ResourceHandlerRegistry registry) {
        registry.addResourceHandler("/js/**").addResourceLocations("/js/");
        registry.addResourceHandler("/images/**").addResourceLocations("/images/");
        registry.addResourceHandler("/style/**").addResourceLocations("/style/");
        registry.addResourceHandler("/dist/**").addResourceLocations("/dist/");
    }
	 
	@Bean
	public CommonsMultipartResolver multipartResolver() {
		 CommonsMultipartResolver commonsMultipartResolver = new CommonsMultipartResolver();
		 commonsMultipartResolver.setDefaultEncoding("utf-8");
		 commonsMultipartResolver.setMaxUploadSize(10485760000L);
		 commonsMultipartResolver.setMaxInMemorySize(40960);
		 return commonsMultipartResolver;	    
	}
}
