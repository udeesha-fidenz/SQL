Create View employee_details AS
Select e.EmployeeID,
       e.FirstName,
       e.LastName,
       d.DepartmentName,
       p.PositionTitle,
       e.HireDate
From Employees e;CREATE VIEW customer_orders AS
SELECT c.customer_id, c.first_name, c.last_name, o.order_id, o.order_date, b.title AS book_title, od.quantity, od.price
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
JOIN books b ON od.book_id = b.book_id;
