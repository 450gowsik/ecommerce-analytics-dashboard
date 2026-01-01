-- =============================================
-- SAMPLE DATA FOR E-COMMERCE ANALYTICS
-- =============================================

USE ecommerce_analytics;

-- =============================================
-- CUSTOMERS (50 customers across 8 cities)
-- =============================================
INSERT INTO customers (name, email, city, signup_date) VALUES
('Rahul Sharma', 'rahul.sharma@email.com', 'Mumbai', '2023-01-15'),
('Priya Patel', 'priya.patel@email.com', 'Delhi', '2023-01-20'),
('Amit Kumar', 'amit.kumar@email.com', 'Bangalore', '2023-02-05'),
('Sneha Gupta', 'sneha.gupta@email.com', 'Chennai', '2023-02-10'),
('Vikram Singh', 'vikram.singh@email.com', 'Hyderabad', '2023-02-15'),
('Anjali Reddy', 'anjali.reddy@email.com', 'Pune', '2023-03-01'),
('Rajesh Menon', 'rajesh.menon@email.com', 'Kolkata', '2023-03-10'),
('Kavitha Nair', 'kavitha.nair@email.com', 'Jaipur', '2023-03-15'),
('Suresh Iyer', 'suresh.iyer@email.com', 'Mumbai', '2023-03-20'),
('Deepa Krishnan', 'deepa.krishnan@email.com', 'Delhi', '2023-04-01'),
('Arjun Malhotra', 'arjun.malhotra@email.com', 'Bangalore', '2023-04-05'),
('Meera Joshi', 'meera.joshi@email.com', 'Chennai', '2023-04-10'),
('Karan Chopra', 'karan.chopra@email.com', 'Hyderabad', '2023-04-15'),
('Pooja Agarwal', 'pooja.agarwal@email.com', 'Pune', '2023-04-20'),
('Nikhil Verma', 'nikhil.verma@email.com', 'Kolkata', '2023-05-01'),
('Ritu Saxena', 'ritu.saxena@email.com', 'Jaipur', '2023-05-05'),
('Sanjay Rao', 'sanjay.rao@email.com', 'Mumbai', '2023-05-10'),
('Anita Deshmukh', 'anita.deshmukh@email.com', 'Delhi', '2023-05-15'),
('Vivek Pillai', 'vivek.pillai@email.com', 'Bangalore', '2023-05-20'),
('Swati Mishra', 'swati.mishra@email.com', 'Chennai', '2023-06-01'),
('Gaurav Kapoor', 'gaurav.kapoor@email.com', 'Hyderabad', '2023-06-05'),
('Neha Bhatt', 'neha.bhatt@email.com', 'Pune', '2023-06-10'),
('Rohit Das', 'rohit.das@email.com', 'Kolkata', '2023-06-15'),
('Divya Sinha', 'divya.sinha@email.com', 'Jaipur', '2023-06-20'),
('Aakash Mehta', 'aakash.mehta@email.com', 'Mumbai', '2023-07-01'),
('Shruti Pandey', 'shruti.pandey@email.com', 'Delhi', '2023-07-05'),
('Manoj Tiwari', 'manoj.tiwari@email.com', 'Bangalore', '2023-07-10'),
('Lakshmi Venkat', 'lakshmi.venkat@email.com', 'Chennai', '2023-07-15'),
('Prakash Hegde', 'prakash.hegde@email.com', 'Hyderabad', '2023-07-20'),
('Rekha Kulkarni', 'rekha.kulkarni@email.com', 'Pune', '2023-08-01'),
('Ashok Bose', 'ashok.bose@email.com', 'Kolkata', '2023-08-05'),
('Geeta Rajan', 'geeta.rajan@email.com', 'Jaipur', '2023-08-10'),
('Naveen Sethi', 'naveen.sethi@email.com', 'Mumbai', '2023-08-15'),
('Pallavi Gokhale', 'pallavi.gokhale@email.com', 'Delhi', '2023-08-20'),
('Ramesh Sundaram', 'ramesh.sundaram@email.com', 'Bangalore', '2023-09-01'),
('Uma Maheshwari', 'uma.maheshwari@email.com', 'Chennai', '2023-09-05'),
('Vijay Khanna', 'vijay.khanna@email.com', 'Hyderabad', '2023-09-10'),
('Sunita Chatterjee', 'sunita.chatterjee@email.com', 'Pune', '2023-09-15'),
('Harish Mukherjee', 'harish.mukherjee@email.com', 'Kolkata', '2023-09-20'),
('Jaya Lakshmi', 'jaya.lakshmi@email.com', 'Jaipur', '2023-10-01'),
('Mohan Prasad', 'mohan.prasad@email.com', 'Mumbai', '2023-10-05'),
('Asha Trivedi', 'asha.trivedi@email.com', 'Delhi', '2023-10-10'),
('Kishore Babu', 'kishore.babu@email.com', 'Bangalore', '2023-10-15'),
('Radha Menon', 'radha.menon@email.com', 'Chennai', '2023-10-20'),
('Sunil Chauhan', 'sunil.chauhan@email.com', 'Hyderabad', '2023-11-01'),
('Vandana Sharma', 'vandana.sharma@email.com', 'Pune', '2023-11-05'),
('Dinesh Roy', 'dinesh.roy@email.com', 'Kolkata', '2023-11-10'),
('Kamala Devi', 'kamala.devi@email.com', 'Jaipur', '2023-11-15'),
('Yogesh Patil', 'yogesh.patil@email.com', 'Mumbai', '2023-11-20'),
('Sarita Bajaj', 'sarita.bajaj@email.com', 'Delhi', '2023-12-01');

-- =============================================
-- PRODUCTS (30 products across 5 categories)
-- =============================================
INSERT INTO products (product_name, category, price) VALUES
-- Electronics
('iPhone 14 Pro', 'Electronics', 79999.00),
('Samsung Galaxy S23', 'Electronics', 69999.00),
('MacBook Air M2', 'Electronics', 114999.00),
('Sony WH-1000XM5 Headphones', 'Electronics', 29999.00),
('Apple Watch Series 8', 'Electronics', 45999.00),
('iPad Pro 12.9', 'Electronics', 89999.00),
-- Clothing
('Levis 501 Jeans', 'Clothing', 3499.00),
('Nike Air Max Shoes', 'Clothing', 8999.00),
('Adidas Originals T-Shirt', 'Clothing', 1999.00),
('Allen Solly Formal Shirt', 'Clothing', 1599.00),
('Puma Running Shorts', 'Clothing', 1299.00),
('Ray-Ban Sunglasses', 'Clothing', 7999.00),
-- Home & Kitchen
('Philips Air Fryer', 'Home & Kitchen', 9999.00),
('Prestige Induction Cooktop', 'Home & Kitchen', 3499.00),
('Dyson V15 Vacuum', 'Home & Kitchen', 52999.00),
('Instant Pot Duo', 'Home & Kitchen', 8999.00),
('Borosil Glass Set', 'Home & Kitchen', 999.00),
('Milton Stainless Steel Bottle', 'Home & Kitchen', 599.00),
-- Books
('Atomic Habits', 'Books', 499.00),
('The Psychology of Money', 'Books', 399.00),
('Sapiens', 'Books', 599.00),
('The Alchemist', 'Books', 299.00),
('Rich Dad Poor Dad', 'Books', 449.00),
('Deep Work', 'Books', 549.00),
-- Beauty & Personal Care
('Lakme Foundation', 'Beauty & Personal Care', 899.00),
('Nivea Body Lotion', 'Beauty & Personal Care', 399.00),
('Philips Trimmer', 'Beauty & Personal Care', 1899.00),
('Maybelline Mascara', 'Beauty & Personal Care', 599.00),
('Forest Essentials Face Wash', 'Beauty & Personal Care', 1299.00),
('LOreal Shampoo', 'Beauty & Personal Care', 449.00);

-- =============================================
-- ORDERS (150 orders across 2023)
-- =============================================
INSERT INTO orders (customer_id, order_date, order_status, total_amount) VALUES
-- January 2023
(1, '2023-01-20', 'delivered', 89998.00),
(2, '2023-01-25', 'delivered', 3499.00),
(1, '2023-01-28', 'delivered', 499.00),
-- February 2023
(3, '2023-02-10', 'delivered', 114999.00),
(4, '2023-02-15', 'delivered', 29999.00),
(5, '2023-02-20', 'delivered', 8999.00),
(2, '2023-02-25', 'delivered', 9999.00),
(3, '2023-02-28', 'delivered', 1999.00),
-- March 2023
(6, '2023-03-05', 'delivered', 79999.00),
(7, '2023-03-10', 'delivered', 45999.00),
(8, '2023-03-15', 'delivered', 3499.00),
(1, '2023-03-20', 'delivered', 52999.00),
(9, '2023-03-25', 'delivered', 8999.00),
(4, '2023-03-28', 'delivered', 899.00),
-- April 2023
(10, '2023-04-05', 'delivered', 69999.00),
(11, '2023-04-10', 'delivered', 1599.00),
(12, '2023-04-15', 'delivered', 89999.00),
(13, '2023-04-18', 'delivered', 7999.00),
(14, '2023-04-22', 'delivered', 599.00),
(15, '2023-04-25', 'delivered', 114999.00),
(5, '2023-04-28', 'delivered', 399.00),
-- May 2023
(16, '2023-05-05', 'delivered', 79999.00),
(17, '2023-05-08', 'delivered', 29999.00),
(18, '2023-05-12', 'delivered', 3499.00),
(19, '2023-05-15', 'delivered', 8999.00),
(20, '2023-05-18', 'delivered', 45999.00),
(6, '2023-05-22', 'delivered', 999.00),
(7, '2023-05-25', 'delivered', 1899.00),
(21, '2023-05-28', 'delivered', 52999.00),
-- June 2023
(22, '2023-06-02', 'delivered', 69999.00),
(23, '2023-06-05', 'delivered', 9999.00),
(24, '2023-06-08', 'delivered', 1299.00),
(8, '2023-06-12', 'delivered', 89999.00),
(9, '2023-06-15', 'delivered', 7999.00),
(25, '2023-06-18', 'delivered', 114999.00),
(10, '2023-06-22', 'delivered', 599.00),
(11, '2023-06-25', 'delivered', 449.00),
(26, '2023-06-28', 'delivered', 79999.00),
-- July 2023
(27, '2023-07-02', 'delivered', 45999.00),
(28, '2023-07-05', 'delivered', 29999.00),
(29, '2023-07-08', 'delivered', 3499.00),
(30, '2023-07-12', 'delivered', 8999.00),
(12, '2023-07-15', 'delivered', 1599.00),
(13, '2023-07-18', 'delivered', 52999.00),
(31, '2023-07-22', 'delivered', 69999.00),
(32, '2023-07-25', 'delivered', 999.00),
(14, '2023-07-28', 'delivered', 89999.00),
-- August 2023
(33, '2023-08-02', 'delivered', 79999.00),
(34, '2023-08-05', 'delivered', 9999.00),
(35, '2023-08-08', 'delivered', 114999.00),
(15, '2023-08-12', 'delivered', 29999.00),
(16, '2023-08-15', 'delivered', 7999.00),
(36, '2023-08-18', 'delivered', 45999.00),
(37, '2023-08-22', 'delivered', 3499.00),
(38, '2023-08-25', 'delivered', 8999.00),
(17, '2023-08-28', 'delivered', 1899.00),
-- September 2023
(39, '2023-09-02', 'delivered', 69999.00),
(40, '2023-09-05', 'delivered', 52999.00),
(18, '2023-09-08', 'delivered', 89999.00),
(19, '2023-09-12', 'delivered', 1299.00),
(41, '2023-09-15', 'delivered', 79999.00),
(42, '2023-09-18', 'delivered', 599.00),
(43, '2023-09-22', 'delivered', 114999.00),
(20, '2023-09-25', 'delivered', 9999.00),
(44, '2023-09-28', 'delivered', 29999.00),
-- October 2023
(45, '2023-10-02', 'delivered', 45999.00),
(21, '2023-10-05', 'delivered', 69999.00),
(22, '2023-10-08', 'delivered', 3499.00),
(46, '2023-10-12', 'delivered', 8999.00),
(23, '2023-10-15', 'delivered', 79999.00),
(47, '2023-10-18', 'delivered', 52999.00),
(24, '2023-10-22', 'delivered', 1599.00),
(48, '2023-10-25', 'delivered', 89999.00),
(25, '2023-10-28', 'delivered', 7999.00),
-- November 2023
(49, '2023-11-02', 'delivered', 114999.00),
(26, '2023-11-05', 'delivered', 29999.00),
(27, '2023-11-08', 'delivered', 9999.00),
(50, '2023-11-12', 'delivered', 45999.00),
(28, '2023-11-15', 'delivered', 69999.00),
(29, '2023-11-18', 'delivered', 999.00),
(1, '2023-11-20', 'delivered', 79999.00),
(30, '2023-11-22', 'delivered', 8999.00),
(2, '2023-11-25', 'delivered', 52999.00),
(31, '2023-11-28', 'delivered', 3499.00),
-- December 2023
(3, '2023-12-02', 'delivered', 89999.00),
(32, '2023-12-05', 'delivered', 1899.00),
(4, '2023-12-08', 'delivered', 114999.00),
(33, '2023-12-10', 'delivered', 29999.00),
(5, '2023-12-12', 'delivered', 79999.00),
(34, '2023-12-15', 'delivered', 45999.00),
(6, '2023-12-18', 'delivered', 7999.00),
(35, '2023-12-20', 'delivered', 69999.00),
(7, '2023-12-22', 'delivered', 9999.00),
(36, '2023-12-25', 'delivered', 52999.00),
(8, '2023-12-28', 'delivered', 8999.00),
-- Additional orders to increase volume
(1, '2023-05-15', 'delivered', 159998.00),
(2, '2023-07-20', 'delivered', 125998.00),
(3, '2023-09-10', 'delivered', 184998.00),
(9, '2023-04-12', 'delivered', 35998.00),
(10, '2023-06-28', 'delivered', 48997.00),
(25, '2023-08-05', 'delivered', 194997.00),
(17, '2023-10-15', 'delivered', 139998.00),
(19, '2023-11-08', 'delivered', 167997.00),
(1, '2023-12-15', 'delivered', 234997.00),
(3, '2023-12-20', 'delivered', 204998.00),
(25, '2023-12-22', 'delivered', 289997.00),
(2, '2023-12-24', 'delivered', 174998.00),
(9, '2023-08-18', 'delivered', 95998.00),
(10, '2023-09-22', 'delivered', 85997.00),
(17, '2023-11-25', 'delivered', 124998.00);

-- =============================================
-- ORDER_ITEMS (Matching the orders above)
-- =============================================
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
-- Order 1: iPhone 14 Pro + Apple Watch (Customer 1)
(1, 1, 1, 79999.00),
(1, 5, 1, 9999.00),
-- Order 2: Levis Jeans (Customer 2)
(2, 7, 1, 3499.00),
-- Order 3: Atomic Habits (Customer 1)
(3, 19, 1, 499.00),
-- Order 4: MacBook Air M2 (Customer 3)
(4, 3, 1, 114999.00),
-- Order 5: Sony Headphones (Customer 4)
(5, 4, 1, 29999.00),
-- Order 6: Nike Shoes (Customer 5)
(6, 8, 1, 8999.00),
-- Order 7: Philips Air Fryer (Customer 2)
(7, 13, 1, 9999.00),
-- Order 8: Adidas T-Shirt (Customer 3)
(8, 9, 1, 1999.00),
-- Order 9: iPhone 14 Pro (Customer 6)
(9, 1, 1, 79999.00),
-- Order 10: Apple Watch (Customer 7)
(10, 5, 1, 45999.00),
-- Order 11: Prestige Induction (Customer 8)
(11, 14, 1, 3499.00),
-- Order 12: Dyson Vacuum (Customer 1)
(12, 15, 1, 52999.00),
-- Order 13: Instant Pot (Customer 9)
(13, 16, 1, 8999.00),
-- Order 14: Lakme Foundation (Customer 4)
(14, 25, 1, 899.00),
-- Order 15: Samsung Galaxy (Customer 10)
(15, 2, 1, 69999.00),
-- Order 16: Allen Solly Shirt (Customer 11)
(16, 10, 1, 1599.00),
-- Order 17: iPad Pro (Customer 12)
(17, 6, 1, 89999.00),
-- Order 18: Ray-Ban Sunglasses (Customer 13)
(18, 12, 1, 7999.00),
-- Order 19: Sapiens (Customer 14)
(19, 21, 1, 599.00),
-- Order 20: MacBook Air M2 (Customer 15)
(20, 3, 1, 114999.00),
-- Order 21: Psychology of Money (Customer 5)
(21, 20, 1, 399.00),
-- Order 22: iPhone 14 Pro (Customer 16)
(22, 1, 1, 79999.00),
-- Order 23: Sony Headphones (Customer 17)
(23, 4, 1, 29999.00),
-- Order 24: Prestige Induction (Customer 18)
(24, 14, 1, 3499.00),
-- Order 25: Nike Shoes (Customer 19)
(25, 8, 1, 8999.00),
-- Order 26: Apple Watch (Customer 20)
(26, 5, 1, 45999.00),
-- Order 27: Borosil Glass Set (Customer 6)
(27, 17, 1, 999.00),
-- Order 28: Philips Trimmer (Customer 7)
(28, 27, 1, 1899.00),
-- Order 29: Dyson Vacuum (Customer 21)
(29, 15, 1, 52999.00),
-- Order 30: Samsung Galaxy (Customer 22)
(30, 2, 1, 69999.00),
-- Order 31: Philips Air Fryer (Customer 23)
(31, 13, 1, 9999.00),
-- Order 32: Forest Essentials Face Wash (Customer 24)
(32, 29, 1, 1299.00),
-- Order 33: iPad Pro (Customer 8)
(33, 6, 1, 89999.00),
-- Order 34: Ray-Ban Sunglasses (Customer 9)
(34, 12, 1, 7999.00),
-- Order 35: MacBook Air M2 (Customer 25)
(35, 3, 1, 114999.00),
-- Order 36: Sapiens (Customer 10)
(36, 21, 1, 599.00),
-- Order 37: LOreal Shampoo (Customer 11)
(37, 30, 1, 449.00),
-- Order 38: iPhone 14 Pro (Customer 26)
(38, 1, 1, 79999.00),
-- Order 39: Apple Watch (Customer 27)
(39, 5, 1, 45999.00),
-- Order 40: Sony Headphones (Customer 28)
(40, 4, 1, 29999.00),
-- Order 41: Prestige Induction (Customer 29)
(41, 14, 1, 3499.00),
-- Order 42: Nike Shoes (Customer 30)
(42, 8, 1, 8999.00),
-- Order 43: Allen Solly Shirt (Customer 12)
(43, 10, 1, 1599.00),
-- Order 44: Dyson Vacuum (Customer 13)
(44, 15, 1, 52999.00),
-- Order 45: Samsung Galaxy (Customer 31)
(45, 2, 1, 69999.00),
-- Order 46: Borosil Glass Set (Customer 32)
(46, 17, 1, 999.00),
-- Order 47: iPad Pro (Customer 14)
(47, 6, 1, 89999.00),
-- Order 48: iPhone 14 Pro (Customer 33)
(48, 1, 1, 79999.00),
-- Order 49: Philips Air Fryer (Customer 34)
(49, 13, 1, 9999.00),
-- Order 50: MacBook Air M2 (Customer 35)
(50, 3, 1, 114999.00),
-- Order 51: Sony Headphones (Customer 15)
(51, 4, 1, 29999.00),
-- Order 52: Ray-Ban Sunglasses (Customer 16)
(52, 12, 1, 7999.00),
-- Order 53: Apple Watch (Customer 36)
(53, 5, 1, 45999.00),
-- Order 54: Levis Jeans (Customer 37)
(54, 7, 1, 3499.00),
-- Order 55: Nike Shoes (Customer 38)
(55, 8, 1, 8999.00),
-- Order 56: Philips Trimmer (Customer 17)
(56, 27, 1, 1899.00),
-- Order 57: Samsung Galaxy (Customer 39)
(57, 2, 1, 69999.00),
-- Order 58: Dyson Vacuum (Customer 40)
(58, 15, 1, 52999.00),
-- Order 59: iPad Pro (Customer 18)
(59, 6, 1, 89999.00),
-- Order 60: Forest Essentials Face Wash (Customer 19)
(60, 29, 1, 1299.00),
-- Order 61: iPhone 14 Pro (Customer 41)
(61, 1, 1, 79999.00),
-- Order 62: Sapiens (Customer 42)
(62, 21, 1, 599.00),
-- Order 63: MacBook Air M2 (Customer 43)
(63, 3, 1, 114999.00),
-- Order 64: Philips Air Fryer (Customer 20)
(64, 13, 1, 9999.00),
-- Order 65: Sony Headphones (Customer 44)
(65, 4, 1, 29999.00),
-- Order 66: Apple Watch (Customer 45)
(66, 5, 1, 45999.00),
-- Order 67: Samsung Galaxy (Customer 21)
(67, 2, 1, 69999.00),
-- Order 68: Prestige Induction (Customer 22)
(68, 14, 1, 3499.00),
-- Order 69: Nike Shoes (Customer 46)
(69, 8, 1, 8999.00),
-- Order 70: iPhone 14 Pro (Customer 23)
(70, 1, 1, 79999.00),
-- Order 71: Dyson Vacuum (Customer 47)
(71, 15, 1, 52999.00),
-- Order 72: Allen Solly Shirt (Customer 24)
(72, 10, 1, 1599.00),
-- Order 73: iPad Pro (Customer 48)
(73, 6, 1, 89999.00),
-- Order 74: Ray-Ban Sunglasses (Customer 25)
(74, 12, 1, 7999.00),
-- Order 75: MacBook Air M2 (Customer 49)
(75, 3, 1, 114999.00),
-- Order 76: Sony Headphones (Customer 26)
(76, 4, 1, 29999.00),
-- Order 77: Philips Air Fryer (Customer 27)
(77, 13, 1, 9999.00),
-- Order 78: Apple Watch (Customer 50)
(78, 5, 1, 45999.00),
-- Order 79: Samsung Galaxy (Customer 28)
(79, 2, 1, 69999.00),
-- Order 80: Borosil Glass Set (Customer 29)
(80, 17, 1, 999.00),
-- Order 81: iPhone 14 Pro (Customer 1)
(81, 1, 1, 79999.00),
-- Order 82: Nike Shoes (Customer 30)
(82, 8, 1, 8999.00),
-- Order 83: Dyson Vacuum (Customer 2)
(83, 15, 1, 52999.00),
-- Order 84: Prestige Induction (Customer 31)
(84, 14, 1, 3499.00),
-- Order 85: iPad Pro (Customer 3)
(85, 6, 1, 89999.00),
-- Order 86: Philips Trimmer (Customer 32)
(86, 27, 1, 1899.00),
-- Order 87: MacBook Air M2 (Customer 4)
(87, 3, 1, 114999.00),
-- Order 88: Sony Headphones (Customer 33)
(88, 4, 1, 29999.00),
-- Order 89: iPhone 14 Pro (Customer 5)
(89, 1, 1, 79999.00),
-- Order 90: Apple Watch (Customer 34)
(90, 5, 1, 45999.00),
-- Order 91: Ray-Ban Sunglasses (Customer 6)
(91, 12, 1, 7999.00),
-- Order 92: Samsung Galaxy (Customer 35)
(92, 2, 1, 69999.00),
-- Order 93: Philips Air Fryer (Customer 7)
(93, 13, 1, 9999.00),
-- Order 94: Dyson Vacuum (Customer 36)
(94, 15, 1, 52999.00),
-- Order 95: Nike Shoes (Customer 8)
(95, 8, 1, 8999.00),
-- Large multi-item orders (96-110)
-- Order 96: Customer 1 - Multiple high-value items
(96, 1, 1, 79999.00),
(96, 3, 1, 79999.00),
-- Order 97: Customer 2 - Multiple items
(97, 3, 1, 114999.00),
(97, 8, 1, 8999.00),
(97, 19, 2, 999.00),
-- Order 98: Customer 3 - High-value bundle
(98, 6, 1, 89999.00),
(98, 5, 1, 45999.00),
(98, 4, 1, 29999.00),
(98, 19, 2, 499.00),
-- Order 99: Customer 9 - Electronics bundle
(99, 4, 1, 29999.00),
(99, 8, 1, 5999.00),
-- Order 100: Customer 10 - Multiple categories
(100, 5, 1, 45999.00),
(100, 7, 1, 2999.00),
-- Order 101: Customer 25 - Premium bundle
(101, 3, 1, 114999.00),
(101, 1, 1, 79999.00),
-- Order 102: Customer 17 - High value
(102, 6, 1, 89999.00),
(102, 5, 1, 45999.00),
(102, 13, 1, 3999.00),
-- Order 103: Customer 19 - Mega order
(103, 3, 1, 114999.00),
(103, 15, 1, 52999.00),
-- Order 104: Customer 1 - December premium (LARGEST)
(104, 3, 1, 114999.00),
(104, 6, 1, 89999.00),
(104, 4, 1, 29999.00),
-- Order 105: Customer 3 - December high value
(105, 3, 1, 114999.00),
(105, 6, 1, 89999.00),
-- Order 106: Customer 25 - December mega (TOP SPENDER)
(106, 3, 1, 114999.00),
(106, 6, 1, 89999.00),
(106, 1, 1, 79999.00),
(106, 4, 1, 5000.00),
-- Order 107: Customer 2 - December bundle
(107, 6, 1, 89999.00),
(107, 1, 1, 79999.00),
(107, 19, 5, 999.00),
-- Order 108: Customer 9 - August premium
(108, 1, 1, 79999.00),
(108, 13, 1, 15999.00),
-- Order 109: Customer 10 - September bundle
(109, 1, 1, 79999.00),
(109, 8, 1, 5999.00),
-- Order 110: Customer 17 - November high value
(110, 6, 1, 89999.00),
(110, 5, 1, 34999.00);
