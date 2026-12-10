CREATE TABLE Review (
    Review_ID    VARCHAR(10)  Primary Key  NOT NULL,
    user_id      VARCHAR(10)   NOT NULL,
    vehicle_id   VARCHAR(10)   NOT NULL,
    booking_id   VARCHAR(10)   NOT NULL,
    rating       INT           NOT NULL,
    comment      NVARCHAR(300) NULL,
    review_date  DATE          NOT NULL,
    CONSTRAINT FK_Review_User     FOREIGN KEY (user_id)    REFERENCES [User](User_ID),
    CONSTRAINT FK_Review_Vehicle  FOREIGN KEY (vehicle_id) REFERENCES Vehicle(Vehicle_ID),
    CONSTRAINT FK_Review_Booking  FOREIGN KEY (booking_id) REFERENCES Booking(Booking_ID),
    CONSTRAINT UQ_Review_Booking  UNIQUE (booking_id),
    CONSTRAINT CK_Review_Rating   CHECK (rating BETWEEN 1 AND 5)
);





INSERT INTO Review (Review_ID, user_id, vehicle_id, booking_id, rating, comment, review_date)
VALUES('R001', 'U022', 'V035', 'B001', 4, N'The car was new and the price was very reasonable.', '2025-02-12'),
('R002', 'U019', 'V022', 'B002', 4, N'Fast paperwork, done in half an hour.', '2025-02-26'),
('R003', 'U020', 'V023', 'B003', 2, N'Fast paperwork, done in half an hour.', '2025-03-19'),
('R004', 'U022', 'V009', 'B004', 5, N'Fast paperwork, done in half an hour.', '2025-04-01'),
('R005', 'U002', 'V019', 'B006', 4, N'The car was new and the price was very reasonable.', '2025-05-03'),
('R006', 'U010', 'V013', 'B007', 3, NULL, '2025-05-02'),
('R007', 'U024', 'V031', 'B008', 4, N'Fair price and respectful staff, I would come back.', '2025-05-28'),
('R008', 'U016', 'V006', 'B009', 3, N'The car was acceptable, but fuel consumption is a bit high.', '2025-06-19'),
('R009', 'U023', 'V025', 'B010', 1, N'Fair price and respectful staff, I would come back.', '2025-06-27'),
('R010', 'U023', 'V001', 'B011', 4, NULL, '2025-07-17'),
('R011', 'U012', 'V050', 'B012', 3, N'The car was new and the price was very reasonable.', '2025-08-03'),
('R012', 'U030', 'V015', 'B013', 4, N'Fair price and respectful staff, I would come back.', '2025-08-01'),
('R013', 'U005', 'V003', 'B014', 4, N'The car drives well but the AC needs servicing.', '2025-08-16'),
('R014', 'U012', 'V050', 'B015', 4, N'They were late with the pickup and I paid for an extra day.', '2025-09-13'),
('R015', 'U017', 'V015', 'B016', 5, N'Everything was fine, but the car needs a wash.', '2025-09-20'),
('R016', 'U014', 'V044', 'B018', 5, N'Fair price and respectful staff, I would come back.', '2025-10-16'),
('R017', 'U036', 'V012', 'B019', 4, N'Excellent service and the office helped me with everything.', '2025-10-29'),
('R018', 'U033', 'V011', 'B020', 5, N'Fast paperwork, done in half an hour.', '2025-11-20'),
('R019', 'U035', 'V032', 'B021', 4, N'Fast paperwork, done in half an hour.', '2025-12-02'),
('R020', 'U025', 'V039', 'B022', 5, N'The car was exactly as described, a comfortable experience.', '2025-12-14'),
('R021', 'U034', 'V019', 'B023', 2, N'Excellent service and the office helped me with everything.', '2026-01-02'),
('R022', 'U035', 'V036', 'B024', 5, N'The car was acceptable, but fuel consumption is a bit high.', '2026-01-19'),
('R023', 'U024', 'V032', 'B025', 2, N'The car was acceptable, but fuel consumption is a bit high.', '2026-02-06'),
('R024', 'U024', 'V001', 'B026', 4, N'Fast paperwork, done in half an hour.', '2026-02-11'),
('R025', 'U050', 'V009', 'B028', 5, N'Fair price and respectful staff, I would come back.', '2026-03-25'),
('R026', 'U003', 'V007', 'B029', 4, N'The car was exactly as described, a comfortable experience.', '2026-03-29'),
('R027', 'U020', 'V010', 'B030', 2, N'Fair price and respectful staff, I would come back.', '2026-04-11'),
('R028', 'U035', 'V027', 'B031', 4, NULL, '2026-05-03'),
('R029', 'U033', 'V007', 'B032', 2, N'Fast paperwork, done in half an hour.', '2026-05-17'),
('R030', 'U036', 'V027', 'B033', 5, N'Everything was fine, but the car needs a wash.', '2026-05-23'),
('R031', 'U049', 'V010', 'B034', 2, N'Fair price and respectful staff, I would come back.', '2026-06-14'),
('R032', 'U012', 'V012', 'B035', 5, N'Excellent service and the office helped me with everything.', '2026-06-26'),
('R033', 'U023', 'V010', 'B036', 4, N'Pickup was half an hour late, otherwise all good.', '2026-07-16'),
('R034', 'U033', 'V020', 'B037', 3, N'The car drives well but the AC needs servicing.', '2026-07-23'),
('R035', 'U022', 'V043', 'B038', 3, N'Pickup was half an hour late, otherwise all good.', '2026-08-10'),
('R036', 'U024', 'V040', 'B039', 2, N'The car drives well but the AC needs servicing.', '2026-08-28'),
('R037', 'U036', 'V044', 'B040', 4, N'Pickup was half an hour late, otherwise all good.', '2026-09-09'),
('R038', 'U050', 'V013', 'B042', 2, N'The car was exactly as described, a comfortable experience.', '2026-10-04'),
('R039', 'U026', 'V016', 'B043', 5, N'The car was new and the price was very reasonable.', '2026-11-02'),
('R040', 'U029', 'V013', 'B044', 4, N'The car was new and the price was very reasonable.', '2026-11-10'),
('R041', 'U011', 'V050', 'B045', 5, N'Pickup was half an hour late, otherwise all good.', '2026-11-18'),
('R042', 'U048', 'V018', 'B046', 5, N'The car was acceptable, but fuel consumption is a bit high.', '2026-11-30');






