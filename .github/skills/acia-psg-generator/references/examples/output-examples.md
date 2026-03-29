# PSG Output Examples

A collection of output examples that serve as granularity benchmarks for PSG generation. Compare correct examples with NG examples to determine appropriate splitting granularity.

---

## Multi-Module Composition (Web + Batch + Front)

A correct example showing that Context Index uses a single flat table even in multi-module compositions. Module ownership is identified by prefixing category names with module names. Organization namespace prefixes within each module are written as concrete paths since there is only one variant. Why this example is correct: Architecture layers within each module (controller/service/mapper/tasklet/config/views/stores) are split into independent categories. Business logic layers within the common module are also separated as independent categories. Resource-only modules are categorized by the role of their deployed assets. For detailed aggregation/granularity criteria, refer to the "Aggregation / Granularity Application Guidelines" in output-spec.md.

```markdown
## Project Structure Guide (PSG)

### Overview

A multi-module workspace for a business application system. Composed of a Spring Boot + Vue 3 web application and Spring Batch processing.

### Context Index

| Category                     | Folder Path                                                    | Role                                                           |
| ---------------------------- | -------------------------------------------------------------- | -------------------------------------------------------------- |
| Web REST Controllers         | myapp_web_app/src/main/java/com/example/myapp/controller/ | HTTP request endpoints receiving client requests               |
| Web Business Logic           | myapp_web_app/src/main/java/com/example/myapp/service/    | Business rule implementation and transaction management         |
| Web Data Access              | myapp_web_app/src/main/java/com/example/myapp/mapper/     | MyBatis interface definitions for DB operations                 |
| Web SQL Definitions          | myapp_web_app/src/main/resources/mapper/{id}/             | SQL definitions via MyBatis Mapper XML                          |
| Common Foundation            | myapp_common/src/main/java/com/example/myapp/common/      | Cross-cutting technical infrastructure for logging, exception handling, and application configuration |
| Common Business Logic        | myapp_common/src/main/java/com/example/myapp/business/    | Reusable business logic shared across multiple features         |
| Batch Processing             | myapp_batch_app/src/main/java/com/example/myapp/tasklet/  | Scheduled batch job implementations using Spring Batch          |
| Batch Configuration          | myapp_batch_app/src/main/java/com/example/myapp/config/   | Batch job definitions and execution schedule configuration      |
| Front Screen Components      | myapp_web_view/src/views/app/                             | Business screen implementations using Vue 3                     |
| Front State Management       | myapp_web_view/src/stores/app/                            | Screen state management using Pinia                             |
| Front Routing                | myapp_web_view/src/router/                                | Screen navigation definitions using Vue Router                  |
| Web Resources & Configuration | myapp_web_app/src/main/resources/                         | application.properties, logback configuration, message bundles  |
| Web Static Assets            | myapp_web_app/src/main/resources/static/                  | Static delivery files: HTML, CSS, JavaScript                    |

### Navigation Guide

- Module composition: 4 modules — Web (myapp_web_app), Batch (myapp_batch_app), Common (myapp_common), Front (myapp_web_view). Each app module depends on Common
- Web REST Controllers → Web Business Logic → Web Data Access → Web SQL Definitions in dependency order
- Front Screen Components and Front State Management correspond 1:1, paired by files with matching names
- When modifying Batch Processing, also check Batch Configuration (job definitions) and corresponding shell scripts / SQL*Loader control files
- Feature ID pattern `BATCH{id}` (batch) / `SCREEN{id}` (screen) is used consistently across file names in each layer
- Web Data Access (Mapper.java) and Web SQL Definitions (Mapper.xml) correspond by file name
```

## Non-Code Workspace (Document Management)

```markdown
## Project Structure Guide (PSG)

### Overview

A workspace for managing team technical documentation. Consolidates design guides, operational procedures, and FAQs.

### Context Index

| Category     | Folder Path      | Role                                        |
| ------------ | ---------------- | ------------------------------------------- |
| Design Guides | docs/design/     | Architecture policies and design decision records |
| Operational Procedures | docs/operations/ | Deployment, monitoring, and incident response procedures |
| FAQ          | docs/faq/        | Accumulated frequently asked questions and answers |
| Templates    | templates/       | Boilerplate templates for document creation  |

### Navigation Guide

- Use Templates when creating new documents
- Check FAQ for impact when modifying Design Guides (when design policies change)
```

## Single-Module Composition (Layered Architecture — Java Web)

A correct example where organization namespace hierarchies are traversed to split categories down to role-based folders. Concrete paths are used since there is only one package variant. Why this example is correct: Input handling (action), business processing (blogic), and data transfer (dto) layer folders are each independent categories as core layers regardless of count. Support folders under cross-cutting concern folders (exception: 1–3 items each) are consolidated into the parent category as support layers below the threshold.

```markdown
## Project Structure Guide (PSG)

### Overview

A Java web sample application. Generates WAR via Maven, providing feature-specific business screens using Struts + iBATIS.

### Context Index

| Category                      | Folder Path                                    | Role                                                                                      |
| ----------------------------- | ---------------------------------------------- | ----------------------------------------------------------------------------------------- |
| Common Actions                | sources/jp/system/toursample/common/action/    | Struts common Action classes                                                              |
| Common Business Logic         | sources/jp/system/toursample/common/blogic/    | Cross-feature common BLogic interfaces and implementations                                |
| Common DTO                    | sources/jp/system/toursample/common/dto/       | Common data transfer objects                                                              |
| Common Exceptions             | sources/jp/system/toursample/common/exception/ | Cross-feature exception classes and handlers                                              |
| Common Foundation             | sources/jp/system/toursample/common/           | Constants, entity classes, filters, tag libraries, utilities, and validators               |
| Feature Business Logic        | sources/jp/system/toursample/{id}/blogic/      | Business logic implementation for each feature {id}                                       |
| Feature Forms                 | sources/jp/system/toursample/{id}/form/        | Input form classes for each feature {id}                                                  |
| Feature DTO                   | sources/jp/system/toursample/{id}/dto/         | Data transfer objects for each feature {id}                                               |
| Resources & SQL Mapping Definitions | sources/                                       | Message bundles (`{id}-messages.properties`) and iBATIS SQL mappers (`sqlMap-{id}.xml`)    |
| Web Static Assets             | webapps/                                       | JSP entry points, CSS, JavaScript, images                                                 |
| Feature JSP Views             | webapps/{id}/                                  | JSP screen templates and CSS for each feature {id}                                        |
| Application-Wide Configuration | webapps/WEB-INF/                               | web.xml, struts-config.xml, sqlMapConfig.xml, Spring contexts                             |
| Feature-Specific Configuration | webapps/WEB-INF/{id}/                          | Struts configuration, Spring contexts, validation definitions for each feature {id}       |
| Application Context           | webapps/META-INF/                              | Container-side deployment configuration via context.xml                                   |
| DB Scripts                    | sqls/{db}/                                     | Schema definitions and data insertion scripts                                             |
| Ant Build Support             | ant/                                           | Ant tasks for deployment and compilation                                                  |
| Framework Libraries           | system/                                        | Bundled framework support library Javadoc JARs (doc/) and source JARs (src/)              |

### Navigation Guide

- Application-Wide Configuration's `sqlMapConfig.xml` references Resources & SQL Mapping Definitions, so check consistency in the order Config → Mapper → DB Scripts
- Feature JSP Views (`webapps/{id}/`) and Feature Business Logic (`sources/jp/system/toursample/{id}/`) correspond 1:1 via the feature ID pattern `{id}`
- Resources & SQL Mapping Definitions coexist at the same path `sources/`. `{id}-messages.properties` is i18n, `sqlMap-{id}.xml` is mapper
- Build artifacts (`target/`, `webapps/WEB-INF/classes/`) and AI skill definitions (`.github/skills/`) are excluded from Context Index
```

## Single-Module Composition (Layered Architecture — Python Web API)

A correct example for a composition without organization namespace hierarchies. Feature folders are used directly as categories. Why this example is correct: Endpoint definitions (routers), business processing (services), data access (repositories), data models (models), and DTO (schemas) are independent categories as core layers. Infrastructure/configuration folders (db, core) are independent as support layers since they have 4 or more files.

```markdown
## Project Structure Guide (PSG)

### Overview

A REST API for inventory management. Built with FastAPI + SQLAlchemy + Alembic, with Pytest-based testing.

### Context Index

| Category              | Folder Path       | Role                                         |
| --------------------- | ----------------- | -------------------------------------------- |
| API Routers           | app/routers/      | Endpoint definitions via FastAPI routers      |
| Business Logic        | app/services/     | Domain logic and use case implementations     |
| Data Access           | app/repositories/ | DB operation abstraction via SQLAlchemy        |
| Data Models           | app/models/       | SQLAlchemy ORM model definitions               |
| Schema Definitions    | app/schemas/      | Pydantic request/response DTOs                 |
| DB Configuration      | app/db/           | Database connection settings and session management |
| Application Settings  | app/core/         | Environment variables, authentication, security settings |
| Migrations            | migrations/       | Schema change history via Alembic              |
| Tests                 | tests/            | Unit and integration tests via pytest          |

### Navigation Guide

- API Routers → Business Logic → Data Access → Data Models in dependency order
- Schema Definitions are used as request/response types for API Routers, managed separately from Data Models
- Migrations track Data Models changes and manage schema change history
- `app/core/`'s `security.py` handles JWT authentication, used as dependency injection in each router
```

## Granularity NG Examples

### NG: Stopping at package root / module root

```markdown
### Context Index

| Category                | Folder Path                   | Role                                             |
| ----------------------- | ----------------------------- | ------------------------------------------------ |
| Application Source      | sources/jp/system/toursample/ | Java packages for controller/service/DAO          |
| Common Library          | myapp_common/            | Logging, exceptions, common models, mappers       |
| Batch Application       | myapp_batch/             | Spring Batch job definitions                      |
```

**Issues**:

- Stops at `sources/jp/system/toursample/` without revealing internal architecture layers like `common/action/`, `common/blogic/`, `{id}/blogic/`, `{id}/form/`
- A single module root row cannot distinguish controller/service/mapper/config/tasklet layers
- Insufficient granularity for AI to determine code placement
```
