<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.funfit.model.Batch" %>
<!DOCTYPE html>
<html class="dark" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Manage Batches | FunFit</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Lexend:wght@400;600;700&amp;family=Inter:wght@400;500;600&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
      tailwind.config = {
        darkMode: "class",
        theme: {
          extend: {
            "colors": {
                    "surface-tint": "#ffb59a",
                    "on-tertiary-container": "#00383a",
                    "surface-container-lowest": "#010f1f",
                    "on-primary-container": "#5c1c00",
                    "on-secondary": "#2b303b",
                    "outline": "#a98a7f",
                    "inverse-on-surface": "#233143",
                    "on-secondary-fixed": "#171c26",
                    "secondary-container": "#444955",
                    "surface-dim": "#051424",
                    "on-surface": "#d4e4fa",
                    "secondary-fixed": "#dee2f1",
                    "tertiary": "#00dce5",
                    "surface-container": "#122131",
                    "on-tertiary": "#003739",
                    "on-surface-variant": "#e2bfb3",
                    "tertiary-container": "#00aab1",
                    "surface": "#051424",
                    "secondary": "#c2c6d4",
                    "on-error-container": "#ffdad6",
                    "outline-variant": "#594138",
                    "on-error": "#690005",
                    "surface-bright": "#2c3a4c",
                    "on-primary-fixed": "#380d00",
                    "error": "#ffb4ab",
                    "primary-fixed": "#ffdbce",
                    "primary": "#ffb59a",
                    "inverse-surface": "#d4e4fa",
                    "surface-container-highest": "#273647",
                    "surface-container-high": "#1c2b3c",
                    "on-tertiary-fixed": "#002021",
                    "on-primary-fixed-variant": "#802a00",
                    "primary-container": "#ff6b2b",
                    "on-background": "#d4e4fa",
                    "tertiary-fixed-dim": "#00dce5",
                    "surface-variant": "#273647",
                    "surface-container-low": "#0d1c2d",
                    "primary-fixed-dim": "#ffb59a",
                    "on-secondary-container": "#b4b8c6",
                    "background": "#051424",
                    "error-container": "#93000a",
                    "tertiary-fixed": "#63f7ff",
                    "on-secondary-fixed-variant": "#424752",
                    "secondary-fixed-dim": "#c2c6d4",
                    "on-tertiary-fixed-variant": "#004f53",
                    "on-primary": "#5b1b00",
                    "inverse-primary": "#a83900"
            },
            "borderRadius": {
                    "DEFAULT": "0.25rem",
                    "lg": "0.5rem",
                    "xl": "0.75rem",
                    "full": "9999px"
            },
            "spacing": {
                    "xl": "32px",
                    "md": "16px",
                    "container_max_width": "1440px",
                    "sm": "8px",
                    "lg": "24px",
                    "gutter": "20px",
                    "xs": "4px",
                    "unit": "4px",
                    "margin": "40px"
            },
            "fontFamily": {
                    "label-md": ["Inter"],
                    "headline-md": ["Lexend"],
                    "body-sm": ["Inter"],
                    "body-lg": ["Inter"],
                    "headline-xl": ["Lexend"],
                    "display-lg": ["Lexend"],
                    "body-md": ["Inter"]
            },
            "fontSize": {
                    "label-md": ["12px", {"lineHeight": "1", "letterSpacing": "0.05em", "fontWeight": "600"}],
                    "headline-md": ["24px", {"lineHeight": "1.3", "fontWeight": "600"}],
                    "body-sm": ["14px", {"lineHeight": "1.5", "fontWeight": "400"}],
                    "body-lg": ["18px", {"lineHeight": "1.6", "fontWeight": "400"}],
                    "headline-xl": ["32px", {"lineHeight": "1.2", "letterSpacing": "-0.01em", "fontWeight": "600"}],
                    "display-lg": ["48px", {"lineHeight": "1.1", "letterSpacing": "-0.02em", "fontWeight": "700"}],
                    "body-md": ["16px", {"lineHeight": "1.6", "fontWeight": "400"}]
            }
          },
        },
      }
    </script>
<style>
        body {
            background-color: #051424;
            color: #d4e4fa;
        }
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        .glass-card {
            background: rgba(22, 25, 34, 0.8);
            backdrop-filter: blur(12px);
            border: 1px solid #2B303B;
            transition: all 0.3s ease;
        }
        .glass-card:hover {
            background: rgba(30, 34, 45, 0.9);
            box-shadow: 0 0 20px rgba(255, 107, 43, 0.1);
        }
        .zebra-row:nth-child(even) {
            background-color: #0d1c2d;
        }
        .zebra-row:nth-child(odd) {
            background-color: #010f1f;
        }
    </style>
</head>
<body class="font-body-md text-body-md antialiased">
<header class="bg-surface/90 dark:bg-surface/90 backdrop-blur-md docked full-width top-0 z-50 border-b border-outline-variant/30 dark:border-outline-variant/30 fixed w-full">
<div class="flex justify-between items-center px-margin py-4 w-full max-w-container_max_width mx-auto">
<div class="flex items-center gap-xl">
<span class="text-headline-md font-headline-xl text-primary-container dark:text-primary-container tracking-tight">FunFit</span>
<nav class="hidden md:flex items-center gap-lg">
<a class="text-on-surface-variant dark:text-on-surface-variant font-medium hover:text-primary dark:hover:text-primary transition-colors duration-200" href="index.html">Dashboard</a>
<a class="text-primary font-bold border-b-2 border-primary pb-1" href="batches">Batches</a>
<a class="text-on-surface-variant dark:text-on-surface-variant font-medium hover:text-primary dark:hover:text-primary transition-colors duration-200" href="participants">Participants</a>
</nav>
</div>
<div class="flex items-center gap-md">
<div class="w-10 h-10 rounded-full overflow-hidden border-2 border-primary/20">
<img alt="Manager Profile" src="https://lh3.googleusercontent.com/aida-public/AB6AXuBuStD_cYuWipnktyApccU0qDUp9ErwutIfRbFGWteQqKv3amfM7CqiBd2lknissimBSbPnif0Agrjysl8V4NGBPb38AV5b9Ld7a8cw9Z1JOfkaudxMwDV2EoGy9CtdS6yYC9DFrEsHCmgqCfE_MyVe7W9IQ41IyByN4HFtt8IIB422HOX1RkyDtCLnejxC1GuU0lFUGVTuYLNbmoBuc7E3cuy1lXTQAo8P0pED14_ZEfPoZfkHMyKqvnV8AXAVuVRwwL1VbrULrpQy"/>
</div>
</div>
</div>
</header>
<main class="pt-32 pb-xl px-margin max-w-container_max_width mx-auto">
<div class="flex flex-col md:flex-row justify-between items-start md:items-center gap-md mb-xl">
<div>
<h1 class="font-headline-xl text-headline-xl text-on-surface mb-xs">Manage Batches</h1>
<p class="font-body-md text-on-surface-variant">Configure and monitor your facility's training slots.</p>
</div>
</div>
<div class="grid grid-cols-1 lg:grid-cols-12 gap-lg items-start">
<div class="lg:col-span-8">
<div class="glass-card rounded-xl overflow-hidden">
<div class="px-lg py-md border-b border-outline-variant/30 flex justify-between items-center bg-gradient-to-br from-surface-container-high/50 to-transparent">
<h2 class="font-headline-md text-headline-md text-on-surface">Active Batches</h2>
</div>
<div class="overflow-x-auto">
<table class="w-full text-left border-collapse">
<thead>
<tr class="text-on-surface-variant font-label-md text-label-md bg-surface-container-highest/20">
<th class="px-lg py-4 border-b border-outline-variant/20">ID</th>
<th class="px-lg py-4 border-b border-outline-variant/20">Batch Name</th>
<th class="px-lg py-4 border-b border-outline-variant/20">Time Slot</th>
</tr>
</thead>
<tbody>
<% 
   List<Batch> listBatches = (List<Batch>) request.getAttribute("listBatches");
   if (listBatches != null && !listBatches.isEmpty()) {
       for (Batch b : listBatches) {
%>
<tr class="zebra-row hover:brightness-125 transition-all">
<td class="px-lg py-4 text-on-surface font-mono">#B-<%= b.getBid() %></td>
<td class="px-lg py-4 font-semibold text-primary"><%= b.getName() %></td>
<td class="px-lg py-4 text-on-surface-variant"><%= b.getTime() %></td>
</tr>
<% 
       }
   } else {
%>
<tr>
<td colspan="3" class="px-lg py-8 text-center text-on-surface-variant">No batches found. Create your first batch on the right.</td>
</tr>
<% } %>
</tbody>
</table>
</div>
</div>
</div>
<div class="lg:col-span-4 flex flex-col gap-lg">
<div class="glass-card rounded-xl p-lg">
<div class="mb-md">
<h3 class="font-headline-md text-headline-md text-on-surface">Quick Add</h3>
<p class="text-body-sm text-on-surface-variant">Create a new slot instantly.</p>
</div>
<form action="batches" method="post" class="space-y-md">
<div class="space-y-xs">
<label class="font-label-md text-label-md text-on-surface-variant ml-1">Batch Name</label>
<input name="name" required class="w-full bg-[#0A0C10] border border-outline-variant/30 rounded-lg px-md py-3 text-body-md focus:border-primary-container focus:ring-1 focus:ring-primary-container outline-none transition-all" placeholder="e.g. Yoga Flow Morning" type="text"/>
</div>
<div class="space-y-xs">
<label class="font-label-md text-label-md text-on-surface-variant ml-1">Time Slot</label>
<select name="time" class="w-full bg-[#0A0C10] border border-outline-variant/30 rounded-lg px-md py-3 text-body-md focus:border-primary-container focus:ring-1 focus:ring-primary-container outline-none transition-all appearance-none cursor-pointer">
<option>06:00 AM - 07:30 AM</option>
<option>08:00 AM - 09:30 AM</option>
<option>10:00 AM - 11:30 AM</option>
<option>03:00 PM - 04:30 PM</option>
<option>05:00 PM - 06:30 PM</option>
<option>07:00 PM - 08:30 PM</option>
</select>
</div>
<button class="w-full bg-primary-container text-white py-3 rounded-lg font-label-md hover:brightness-110 active:scale-[0.98] transition-all shadow-lg shadow-primary-container/20 mt-md" type="submit">
                            Add New Batch
                        </button>
</form>
</div>
</div>
</div>
</main>
<footer class="mt-xl py-xl px-margin border-t border-outline-variant/10 text-center">
<p class="text-body-sm text-on-surface-variant/40">© 2024 FunFit Pro Management System. All rights reserved.</p>
</footer>
</body></html>
