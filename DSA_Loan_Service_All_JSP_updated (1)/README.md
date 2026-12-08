# DSA Loan Service – JSP version

This is a Spring Boot application using Spring MVC + JSP views (not Thymeleaf).

## Requirements
- JDK 17 or newer
- Eclipse with Maven support
- Internet connection for Maven dependencies on first import

## Import into Eclipse
1. Extract this ZIP.
2. Eclipse > File > Import > Maven > Existing Maven Projects.
3. Select the extracted project folder and finish.
4. Wait for Maven dependencies to download.
5. Run `DsaLoanServiceApplication.java` as Java Application / Spring Boot App.
6. Open http://localhost:8080

## JSP files
All five view pages are JSP files inside:
`src/main/webapp/WEB-INF/jsp/`
- dashboard.jsp
- fragments.jsp
- lead-form.jsp
- leads.jsp
- lead-view.jsp

## Database
Uses an H2 in-memory database. Data is reset when the application stops.
H2 console: http://localhost:8080/h2-console
JDBC URL: jdbc:h2:mem:dsaloan
Username: sa
Password: blank

## Note
This is a JSP conversion of the starter project prepared from the screenshots shared in chat. It is not the academy's original source project. JSP support is configured with WAR packaging and embedded Tomcat Jasper.
