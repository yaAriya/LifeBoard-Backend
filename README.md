# LifeBoard Backend

LifeBoard Backend is a Java web application for managing user cards. It supports different card types (Todo, Task, Goal) and basic user-related operations.

## Main technologies
- Java 25
- Maven (project build and dependencies)
- Spring MVC (`spring-webmvc`) for web controllers
- Spring Context + Dependency Injection (`@Configuration`, `@ComponentScan`, constructor injection)
- Spring ORM + TX (`spring-orm`, `spring-tx`, `@Transactional`)
- Hibernate ORM 7 (SessionFactory, HQL, entity mapping)
- MySQL + HikariCP (database connection and pooling)
- Jakarta Servlet API 6.1 (deployed to an external servlet container)

## Project structure and patterns
- Layered architecture: `controller -> service -> dao -> entity`.
- Controller layer handles HTTP requests and maps errors to HTTP responses.
- Service layer contains business logic, validation calls, and transaction boundaries (`@Transactional`).
- DAO layer uses Hibernate `SessionFactory` and HQL queries.
- Entities use JPA annotations. `Card` uses single-table inheritance (`card_type`) with `TodoCard`, `TaskCard`, and `GoalCard`.
- Validation is implemented with custom validator classes (`Validator`, `CardValidator`, `UserValidator`).
- Custom exceptions are used for service and validation errors (for example `CardServiceException`, `InvalidEntityException`, `NotFoundException`).

## How to run
1. Install Java 25 and a Servlet 6.1 container (for example Tomcat 11+).
2. Create a local MySQL database named `lifeBoard` and check settings in `src/main/resources/database.properties`.
3. Build the project with Maven:
   ```bash
   mvn clean package
   ```
4. Deploy the application to your servlet container.
   - This project is configured as a Spring MVC servlet app (`web.AppInitializer`).
   - It does not include an embedded server.
5. Open the app in a browser through your container URL (for example, `/cards`).

## Notes
- Database schema is updated automatically by Hibernate (`hibernate.hbm2ddl.auto=update`).
- The repository currently has no view templates in `WEB-INF/views`, so controller view names may need a view layer or JSON endpoints for full UI/API usage.
