package itch.tpw;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest(properties = { "EUREKA_USER=eureka", "EUREKA_PASSWORD=prueba" })
class EurekaServerApplicationTests {

	@Test
	void contextLoads() {
	}

}
