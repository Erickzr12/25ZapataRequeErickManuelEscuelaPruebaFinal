package runners;

import com.intuit.karate.junit5.Karate;

class StoreRunnerTest {

    @Karate.Test
    Karate testStore() {
        return Karate.run("classpath:features/store.feature");
    }
}