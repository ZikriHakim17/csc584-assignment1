<%-- 
    Document   : cv_template
    Created on : 19 Jun 2026, 3:38:58 pm
    Author     : muhdz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Professional Resume</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-8">
    <div class="max-w-2xl mx-auto bg-white p-8 shadow-md border-t-8 border-blue-600">
        
        <div class="border-b pb-4">
            <h1 class="text-3xl font-bold text-gray-900">${cvData.name}</h1>
            <p class="text-sm text-gray-600 mt-1">Email: ${cvData.email} | Phone: ${cvData.phone}</p>
        </div>

        <div class="mt-6">
            <h2 class="text-lg font-semibold text-blue-600 uppercase tracking-wider">Education</h2>
            <p class="mt-1 text-gray-700 whitespace-pre-line">${cvData.education}</p>
        </div>

        <div class="mt-6">
            <h2 class="text-lg font-semibold text-blue-600 uppercase tracking-wider">Work Experience</h2>
            <p class="mt-1 text-gray-700 whitespace-pre-line">${cvData.experience}</p>
        </div>

        <div class="mt-6">
            <h2 class="text-lg font-semibold text-blue-600 uppercase tracking-wider">Skills</h2>
            <p class="mt-1 text-gray-700">${cvData.skills}</p>
        </div>

        <div class="mt-8 pt-4 border-t text-center">
            <a href="index.jsp" class="text-sm text-blue-500 hover:underline">← Create Another CV / Go Back</a>
        </div>
    </div>
</body>
</html>