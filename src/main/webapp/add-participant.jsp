<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.funfit.model.Batch" %>
<!DOCTYPE html>
<html class="dark" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Add Participant | FunFit</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=Lexend:wght@600;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "primary": "#ffb59a",
                        "primary-container": "#ff6b2b",
                        "on-surface": "#d4e4fa",
                        "surface": "#051424",
                        "background": "#051424",
                        "outline-variant": "#594138",
                    },
                },
            },
        }
    </script>
<style>
        body { background-color: #051424; color: #d4e4fa; }
        .glass-card { background: rgba(22, 25, 34, 0.8); backdrop-filter: blur(12px); border: 1px solid #2b303b; }
    </style>
</head>
<body class="flex items-center justify-center min-h-screen p-4">
<div class="glass-card rounded-2xl p-xl max-w-md w-full shadow-2xl">
<div class="text-center mb-xl">
<h1 class="text-display-lg font-headline-xl text-primary-container mb-2">FunFit</h1>
<h2 class="text-headline-md font-headline-md text-on-surface">New Participant</h2>
</div>
<form action="add-participant" method="post" class="space-y-md">
<div class="space-y-xs">
<label class="text-label-md font-label-md text-primary/70 uppercase ml-1">Full Name</label>
<input name="name" required class="w-full bg-[#0A0C10] border border-outline-variant/30 rounded-lg px-md py-3 text-on-surface focus:border-primary-container outline-none transition-all" placeholder="Alex Sterling" type="text"/>
</div>
<div class="space-y-xs">
<label class="text-label-md font-label-md text-primary/70 uppercase ml-1">Phone</label>
<input name="phone" required class="w-full bg-[#0A0C10] border border-outline-variant/30 rounded-lg px-md py-3 text-on-surface focus:border-primary-container outline-none transition-all" placeholder="+1 (555) 000-0000" type="tel"/>
</div>
<div class="space-y-xs">
<label class="text-label-md font-label-md text-primary/70 uppercase ml-1">Email</label>
<input name="email" required class="w-full bg-[#0A0C10] border border-outline-variant/30 rounded-lg px-md py-3 text-on-surface focus:border-primary-container outline-none transition-all" placeholder="alex@example.com" type="email"/>
</div>
<div class="space-y-xs">
<label class="text-label-md font-label-md text-primary/70 uppercase ml-1">Batch</label>
<select name="bid" required class="w-full bg-[#0A0C10] border border-outline-variant/30 rounded-lg px-md py-3 text-on-surface focus:border-primary-container outline-none appearance-none">
<% 
   List<Batch> listBatches = (List<Batch>) request.getAttribute("listBatches");
   if (listBatches != null) {
       for (Batch b : listBatches) {
%>
<option value="<%= b.getBid() %>"><%= b.getName() %> (<%= b.getTime() %>)</option>
<% 
       }
   }
%>
</select>
</div>
<button class="w-full bg-primary-container text-white py-4 rounded-xl font-headline-md text-body-md hover:brightness-110 active:scale-95 transition-all shadow-lg shadow-primary-container/30 mt-lg" type="submit">
            Complete Registration
        </button>
<a href="index.html" class="block text-center text-body-sm text-on-surface-variant hover:text-primary mt-md transition-colors">Cancel and return home</a>
</form>
</div>
</body></html>
