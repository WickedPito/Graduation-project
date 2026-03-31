package com.wst;

import org.springframework.context.annotation.ComponentScan;
import org.springframework.context.annotation.Configuration;
import org.springframework.context.annotation.EnableAspectJAutoProxy;

@Configuration
@ComponentScan

@EnableAspectJAutoProxy
//@PropertySource("classpath:dbconfig.properties")
public class AppConfig {

}
