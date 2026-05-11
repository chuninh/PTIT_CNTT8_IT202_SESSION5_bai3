-- Input:
-- bảng Drivers:status, trust_score,	distance_km	,driver_id,	driver_name,phone ,vehicle_type
-- output:
-- Danh sách tài xế hợp lệ để hệ thống auto-assign:driver_id, driver_name, distance_km ,trust_score
-- where :Do dùng AND, nên tài xế phải thỏa mãn TẤT CẢ điều kiện
-- Các tài xế: bị khóa,offline,trust thấp → bị loại ngay trước khi sắp xếp
-- ORDER BY sắp xếp đa tầng: ORDER BY distance_km ASC, trust_score DESC
-- Cơ chế hoạt động:
-- Tầng 1: distance_km ASC  Gần hơn đứng trước 1km ưu tiên hơn 2km.
-- Tầng 2 (Tie-breaker) :Nếu 2 tài xế cùng khoảng cách: trust_score DESC

-- thực thi :
SELECT driver_id,driver_name,phone,vehicle_type,distance_km,trust_score
FROM Drivers
WHERE status = 'AVAILABLE'
  AND trust_score >= 80 
ORDER BY distance_km ASC,
         trust_score DESC;