# API Testing Script for ISOK Lab 07 - Course Management System
# Base URL
$baseUrl = "http://127.0.0.1:8000"

# ============================================================================
# COURSE OPERATIONS
# ============================================================================

Write-Host "=== COURSE OPERATIONS ===" -ForegroundColor Cyan

# 1. List all courses
Write-Host "`n1. List all courses:" -ForegroundColor Yellow
Invoke-RestMethod -Uri "$baseUrl/courses" -Method Get

# 2. Search courses by title
Write-Host "`n2. Search courses by title 'dolor':" -ForegroundColor Yellow
Invoke-RestMethod -Uri "$baseUrl/courses?search=dolor" -Method Get

# 3. Filter courses by level
Write-Host "`n3. Filter courses by level 'advanced':" -ForegroundColor Yellow
Invoke-RestMethod -Uri "$baseUrl/courses?level=advanced" -Method Get

# 4. Create a course
Write-Host "`n4. Create a new course:" -ForegroundColor Yellow
$courseBody = @{
    title = "Advanced Laravel Development"
    summary = "Learn advanced Laravel concepts and best practices"
    level = "advanced"
    start_date = "2026-03-15"
    seats = 25
} | ConvertTo-Json
Invoke-RestMethod -Uri "$baseUrl/courses" -Method Post -Body $courseBody -ContentType "application/json"

# 5. Show a specific course with enrollments
Write-Host "`n5. Show course details (ID: 1):" -ForegroundColor Yellow
Invoke-RestMethod -Uri "$baseUrl/courses/1" -Method Get

# 6. Update a course
Write-Host "`n6. Update a course (ID: 1):" -ForegroundColor Yellow
$updateCourseBody = @{
    title = "Updated Course Title"
    summary = "Updated course summary"
    level = "intermediate"
    start_date = "2026-04-01"
    seats = 40
} | ConvertTo-Json
Invoke-RestMethod -Uri "$baseUrl/courses/1" -Method Put -Body $updateCourseBody -ContentType "application/json"

# ============================================================================
# ENROLLMENT OPERATIONS
# ============================================================================

Write-Host "`n=== ENROLLMENT OPERATIONS ===" -ForegroundColor Cyan

# 7. Create an enrollment
Write-Host "`n7. Create a new enrollment:" -ForegroundColor Yellow
$enrollmentBody = @{
    course_id = 2
    student_name = "John Smith"
    seats_requested = 2
} | ConvertTo-Json
$enrollment = Invoke-RestMethod -Uri "$baseUrl/enrollments" -Method Post -Body $enrollmentBody -ContentType "application/json"
$enrollmentId = $enrollment.id

# 8. Approve an enrollment
Write-Host "`n8. Approve enrollment (ID: $enrollmentId):" -ForegroundColor Yellow
Invoke-RestMethod -Uri "$baseUrl/enrollments/$enrollmentId/approve" -Method Put -ContentType "application/json"

# 9. Create another enrollment to test drop
Write-Host "`n9. Create another enrollment for drop test:" -ForegroundColor Yellow
$enrollmentBody2 = @{
    course_id = 3
    student_name = "Jane Doe"
    seats_requested = 1
} | ConvertTo-Json
$enrollment2 = Invoke-RestMethod -Uri "$baseUrl/enrollments" -Method Post -Body $enrollmentBody2 -ContentType "application/json"
$enrollmentId2 = $enrollment2.id

# First approve it
Write-Host "`n10. Approve the second enrollment (ID: $enrollmentId2):" -ForegroundColor Yellow
Invoke-RestMethod -Uri "$baseUrl/enrollments/$enrollmentId2/approve" -Method Put -ContentType "application/json"

# Then drop it
Write-Host "`n11. Drop the enrollment (ID: $enrollmentId2):" -ForegroundColor Yellow
Invoke-RestMethod -Uri "$baseUrl/enrollments/$enrollmentId2/drop" -Method Put -ContentType "application/json"

# ============================================================================
# DELETE OPERATION
# ============================================================================

Write-Host "`n=== DELETE OPERATION ===" -ForegroundColor Cyan

# 12. Try to delete a course with approved enrollments (should fail)
Write-Host "`n12. Try to delete course with approved enrollments (should fail):" -ForegroundColor Yellow
Try {
    Invoke-RestMethod -Uri "$baseUrl/courses/2" -Method Delete
}
Catch {
    Write-Host "Error (expected): $($_.Exception.Message)" -ForegroundColor Red
}

# 13. Delete a course without approved enrollments (should succeed)
Write-Host "`n13. Delete a course without approved enrollments:" -ForegroundColor Yellow
Try {
    Invoke-RestMethod -Uri "$baseUrl/courses/5" -Method Delete
}
Catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`n=== Testing Complete ===" -ForegroundColor Green
