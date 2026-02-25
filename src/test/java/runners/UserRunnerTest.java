package runners;

import com.intuit.karate.junit5.Karate;

class UserRunnerTest {

    @Karate.Test
    Karate testUser() {
        return Karate.run("classpath:features/user.feature");
    }
}