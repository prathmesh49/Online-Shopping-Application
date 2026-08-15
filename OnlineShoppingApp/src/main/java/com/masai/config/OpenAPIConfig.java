package com.masai.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.info.License;
import io.swagger.v3.oas.models.servers.Server;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenAPIConfig {

    @Bean
    public OpenAPI shopKaroOpenAPI() {
        return new OpenAPI()
                .info(new Info()
                        .title("ShopKaro Online Shopping API")
                        .description("Swagger UI documentation for ShopKaro controllers")
                        .version("v1")
                        .contact(new Contact()
                                .name("ShopKaro Support")
                                .email("support@shopkaro.example.com"))
                        .license(new License()
                                .name("Apache 2.0")
                                .url("https://www.apache.org/licenses/LICENSE-2.0.html")))
                .addServersItem(new Server().url("https://verbose-guide-qjg7pq797qv39wwj-8080.app.github.dev"));
    }
}
