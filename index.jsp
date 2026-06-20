<%-- 
    Document   : index
    Created on : 19 Jun 2026, 3:37:57 pm
    Author     : muhdz
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>CV Maker Form</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 p-6">
    <div class="max-w-xl mx-auto bg-white p-6 rounded-lg shadow-md">
        <div class="flex justify-between items-center mb-6">
            <h2 class="text-xl font-bold text-gray-800">Enter Your CV Details</h2>
            <a href="CVServlet?action=example" class="bg-gray-600 text-white px-3 py-1.5 rounded text-sm hover:bg-gray-700">
                View Example CV
            </a>
        </div>

        <form action="CVServlet" method="POST" class="space-y-4">
            <div>
                <label class="block text-sm font-medium">Full Name</label>
                <input type="text" name="name" required class="w-full border p-2 rounded">
            </div>
            <div class="grid grid-cols-2 gap-4">
                <div>
                    <label class="block text-sm font-medium">Email</label>
                    <input type="email" name="email" required class="w-full border p-2 rounded">
                </div>
                <div>
                    <label class="block text-sm font-medium">Phone</label>
                    <input type="text" name="phone" required class="w-full border p-2 rounded">
                </div>
            </div>
            <div>
                <label class="block text-sm font-medium">Education</label>
                <textarea name="education" required class="w-full border p-2 rounded" rows="2"></textarea>
            </div>
            <div>
                <label class="block text-sm font-medium">Work Experience</label>
                <textarea name="experience" required class="w-full border p-2 rounded" rows="2"></textarea>
            </div>
            <div>
                <label class="block text-sm font-medium">Skills</label>
                <input type="text" name="skills" required class="w-full border p-2 rounded" placeholder="e.g. Java, Git, HTML">
            </div>
            <button type="submit" class="w-full bg-blue-600 text-white py-2 rounded font-semibold hover:bg-blue-700">
                Generate CV
            </button>
        </form>
    </div>
</body>
</html>