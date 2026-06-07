-- 1. Tạo schema
CREATE SCHEMA IF NOT EXISTS bai_10;

-- 2. Tạo bảng Sales theo đúng yêu cầu
CREATE TABLE bai_10.Sales (
                              sale_id SERIAL PRIMARY KEY,
                              customer_id INT,
                              amount NUMERIC(10,2),
                              sale_date DATE
);

-- 3. Thêm dữ liệu mẫu (Các hóa đơn rải rác trong tháng 5 và tháng 6 năm 2026)
INSERT INTO bai_10.Sales (customer_id, amount, sale_date) VALUES
                                                              (1, 500.00, '2026-05-15'),
                                                              (2, 300.00, '2026-05-20'),
                                                              (1, 1200.00, '2026-06-01'), -- Bắt đầu tháng 6
                                                              (3, 800.00, '2026-06-05'),
                                                              (2, 450.00, '2026-06-15');
CREATE OR REPLACE PROCEDURE bai_10.calculate_total_sales(
    p_start_date DATE,
    p_end_date DATE,
    OUT p_total NUMERIC
)
    LANGUAGE plpgsql
AS $$
BEGIN
    -- Tính tổng doanh thu trong khoảng ngày truyền vào
    SELECT COALESCE(SUM(amount), 0) INTO p_total
    FROM bai_10.Sales
    WHERE sale_date BETWEEN p_start_date AND p_end_date;
END;
$$;
DO $$
    DECLARE
        v_total_revenue NUMERIC; -- Biến hứng kết quả trả về
    BEGIN
        -- Gọi Procedure, truyền vào ngày bắt đầu và ngày kết thúc của tháng 6
        CALL bai_10.calculate_total_sales('2026-06-01', '2026-06-30', v_total_revenue);

        -- In báo cáo ra màn hình Console
        RAISE NOTICE '📊 BÁO CÁO DOANH THU:';
        RAISE NOTICE 'Từ ngày 01/06/2026 đến 30/06/2026 tổng thu là: % VNĐ', v_total_revenue;
    END;
$$;