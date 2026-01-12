# 1. Login
try {
    Write-Host "Attempting Login..."
    $loginResponse = Invoke-RestMethod -Uri "http://127.0.0.1:8000/api/login/" -Method Post -Body @{username="admin"; password="admin123"}
    $token = $loginResponse.access
    Write-Host "Login Successful. Token received."
} catch {
    Write-Error "Login Failed: $_"
    exit 1
}

# 2. Public Blogs
try {
    Write-Host "Fetching Public Blogs..."
    $blogs = Invoke-RestMethod -Uri "http://127.0.0.1:8001/api/blogs/" -Method Get
    Write-Host "Public Blogs: $($blogs | ConvertTo-Json)"
} catch {
    Write-Error "Fetch Public Blogs Failed: $_"
}

# 3. Create Blog
try {
    Write-Host "Creating Blog..."
    $headers = @{Authorization = "Bearer $token"}
    $newBlog = Invoke-RestMethod -Uri "http://127.0.0.1:8001/api/blogs/create/" -Method Post -Headers $headers -Body @{title="My First Blog"; content="Hello World"}
    Write-Host "Created Blog: $($newBlog | ConvertTo-Json)"
} catch {
    Write-Error "Create Blog Failed: $_"
}

# 4. List Blogs again
try {
    Write-Host "Fetching All Blogs..."
    $blogs = Invoke-RestMethod -Uri "http://127.0.0.1:8001/api/blogs/" -Method Get
    Write-Host "All Blogs: $($blogs | ConvertTo-Json)"
} catch {
    Write-Error "Fetch All Blogs Failed: $_"
}
