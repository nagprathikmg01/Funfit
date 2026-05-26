<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.funfit.model.Participant" %>
<%@ page import="com.funfit.model.Batch" %>
<!DOCTYPE html>
<html class="dark" lang="en"><head>
<meta charset="utf-8"/>
<meta content="width=device-width, initial-scale=1.0" name="viewport"/>
<title>Manage Participants | FunFit</title>
<script src="https://cdn.tailwindcss.com?plugins=forms,container-queries"></script>
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=Lexend:wght@600;700&amp;display=swap" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:wght,FILL@100..700,0..1&amp;display=swap" rel="stylesheet"/>
<script id="tailwind-config">
        tailwind.config = {
            darkMode: "class",
            theme: {
                extend: {
                    "colors": {
                        "on-tertiary-fixed": "#002021",
                        "on-secondary-fixed": "#171c26",
                        "primary": "#ffb59a",
                        "primary-container": "#ff6b2b",
                        "on-surface": "#d4e4fa",
                        "on-secondary": "#2b303b",
                        "surface-dim": "#051424",
                        "surface-container-lowest": "#010f1f",
                        "background": "#051424",
                        "on-tertiary": "#003739",
                        "surface-tint": "#ffb59a",
                        "surface-container-high": "#1c2b3c",
                        "on-surface-variant": "#e2bfb3",
                        "on-secondary-container": "#b4b8c6",
                        "inverse-surface": "#d4e4fa",
                        "tertiary-fixed": "#63f7ff",
                        "on-primary-container": "#5c1c00",
                        "error": "#ffb4ab",
                        "primary-fixed-dim": "#ffb59a",
                        "outline-variant": "#594138",
                        "inverse-on-surface": "#233143",
                        "error-container": "#93000a",
                        "surface-container": "#122131",
                        "surface": "#051424",
                        "outline": "#a98a7f",
                        "on-secondary-fixed-variant": "#424752",
                        "surface-bright": "#2c3a4c",
                        "on-tertiary-container": "#00383a",
                        "surface-container-highest": "#273647",
                        "secondary-fixed": "#dee2f1",
                        "tertiary": "#00dce5",
                        "on-error-container": "#ffdad6",
                        "secondary-fixed-dim": "#c2c6d4",
                        "on-background": "#d4e4fa",
                        "tertiary-container": "#00aab1",
                        "on-primary-fixed-variant": "#802a00",
                        "tertiary-fixed-dim": "#00dce5",
                        "on-error": "#690005",
                        "primary-fixed": "#ffdbce",
                        "secondary-container": "#444955",
                        "on-tertiary-fixed-variant": "#004f53",
                        "inverse-primary": "#a83900",
                        "surface-variant": "#273647",
                        "on-primary-fixed": "#380d00",
                        "on-primary": "#5b1b00",
                        "secondary": "#c2c6d4",
                        "surface-container-low": "#0d1c2d"
                    },
                    "borderRadius": {
                        "DEFAULT": "0.25rem",
                        "lg": "0.5rem",
                        "xl": "0.75rem",
                        "full": "9999px"
                    },
                    "spacing": {
                        "xs": "4px",
                        "sm": "8px",
                        "md": "16px",
                        "container_max_width": "1440px",
                        "lg": "24px",
                        "margin": "40px",
                        "unit": "4px",
                        "gutter": "20px",
                        "xl": "32px"
                    },
                    "fontFamily": {
                        "body-md": ["Inter"],
                        "display-lg": ["Lexend"],
                        "headline-md": ["Lexend"],
                        "body-sm": ["Inter"],
                        "label-md": ["Inter"],
                        "headline-xl": ["Lexend"],
                        "body-lg": ["Inter"]
                    },
                    "fontSize": {
                        "body-md": ["16px", {"lineHeight": "1.6", "fontWeight": "400"}],
                        "display-lg": ["48px", {"lineHeight": "1.1", "letterSpacing": "-0.02em", "fontWeight": "700"}],
                        "headline-md": ["24px", {"lineHeight": "1.3", "fontWeight": "600"}],
                        "body-sm": ["14px", {"lineHeight": "1.5", "fontWeight": "400"}],
                        "label-md": ["12px", {"lineHeight": "1", "letterSpacing": "0.05em", "fontWeight": "600"}],
                        "headline-xl": ["32px", {"lineHeight": "1.2", "letterSpacing": "-0.01em", "fontWeight": "600"}],
                        "body-lg": ["18px", {"lineHeight": "1.6", "fontWeight": "400"}]
                    }
                },
            },
        }
    </script>
<style>
        body {
            background-color: #051424;
            color: #d4e4fa;
            font-family: 'Inter', sans-serif;
        }
        .material-symbols-outlined {
            font-variation-settings: 'FILL' 0, 'wght' 400, 'GRAD' 0, 'opsz' 24;
        }
        .glass-card {
            background: rgba(22, 25, 34, 0.8);
            backdrop-filter: blur(12px);
            border: 1px solid #2b303b;
        }
        .hover-glow:hover {
            background-color: #1e222d;
            box-shadow: 0 0 20px rgba(255, 107, 43, 0.1);
            transition: all 0.3s ease;
        }
        .zebra-row:nth-child(even) {
            background-color: rgba(18, 33, 49, 0.4);
        }
    </style>
</head>
<body class="bg-background text-on-surface">
<header class="bg-surface/90 dark:bg-surface/90 backdrop-blur-md docked full-width top-0 z-50 border-b border-outline-variant/30 dark:border-outline-variant/30 sticky">
<div class="flex justify-between items-center px-margin py-4 w-full max-w-container_max_width mx-auto">
<div class="flex items-center gap-xl">
<span class="text-headline-md font-headline-xl text-primary-container dark:text-primary-container tracking-tight font-headline-xl">FunFit</span>
<nav class="hidden md:flex gap-lg items-center">
<a class="text-on-surface-variant dark:text-on-surface-variant font-medium font-body-md text-body-md hover:text-primary dark:hover:text-primary transition-colors duration-200" href="index.html">Dashboard</a>
<a class="text-on-surface-variant dark:text-on-surface-variant font-medium font-body-md text-body-md hover:text-primary dark:hover:text-primary transition-colors duration-200" href="batches">Batches</a>
<a class="text-primary font-bold border-b-2 border-primary pb-1 font-body-md text-body-md hover:text-primary dark:hover:text-primary transition-colors duration-200" href="participants">Participants</a>
</nav>
</div>
<div class="flex items-center gap-md">
<div class="w-10 h-10 rounded-full overflow-hidden border border-outline-variant/30">
<img alt="Manager Profile" src="https://lh3.googleusercontent.com/aida-public/AB6AXuBuStD_cYuWipnktyApccU0qDUp9ErwutIfRbFGWteQqKv3amfM7CqiBd2lknissimBSbPnif0Agrjysl8V4NGBPb38AV5b9Ld7a8cw9Z1JOfkaudxMwDV2EoGy9CtdS6yYC9DFrEsHCmgqCfE_MyVe7W9IQ41IyByN4HFtt8IIB422HOX1RkyDtCLnejxC1GuU0lFUGVTuYLNbmoBuc7E3cuy1lXTQAo8P0pED14_ZEfPoZfkHMyKqvnV8AXAVuVRwwL1VbrULrpQy"/>
</div>
</div>
</div>
</header>
<main class="max-w-container_max_width mx-auto px-margin py-xl space-y-xl">
<section class="flex flex-col md:flex-row md:items-center justify-between gap-md">
<div>
<h1 class="font-headline-xl text-headline-xl text-on-surface mb-xs">Manage Participants</h1>
<p class="font-body-md text-body-md text-on-surface-variant">Oversee and organize all gym members and their assigned training batches.</p>
</div>
</section>
<div class="grid grid-cols-1 lg:grid-cols-12 gap-xl">
<div class="lg:col-span-8">
<div class="glass-card rounded-xl overflow-hidden shadow-2xl">
<div class="px-lg py-md border-b border-outline-variant/20 flex justify-between items-center bg-surface-container-low/50">
<h2 class="font-headline-md text-headline-md text-on-surface flex items-center gap-sm">
<span class="material-symbols-outlined text-primary-container">group</span>
                            Active Roster
                        </h2>
</div>
<div class="overflow-x-auto">
<table class="w-full text-left border-collapse">
<thead>
<tr class="bg-surface-container-high/40 text-on-surface-variant font-label-md text-label-md uppercase tracking-wider">
<th class="px-lg py-md">ID</th>
<th class="px-lg py-md">Name</th>
<th class="px-lg py-md">Phone</th>
<th class="px-lg py-md">Email</th>
<th class="px-lg py-md">Batch ID</th>
</tr>
</thead>
<tbody class="font-body-sm text-body-sm text-on-surface">
<% 
   List<Participant> listParticipants = (List<Participant>) request.getAttribute("listParticipants");
   if (listParticipants != null && !listParticipants.isEmpty()) {
       for (Participant p : listParticipants) {
%>
<tr class="zebra-row hover-glow transition-all">
<td class="px-lg py-md font-medium text-primary">#P-<%= p.getPid() %></td>
<td class="px-lg py-md font-semibold"><%= p.getName() %></td>
<td class="px-lg py-md text-on-secondary-container"><%= p.getPhone() %></td>
<td class="px-lg py-md text-on-secondary-container"><%= p.getEmail() %></td>
<td class="px-lg py-md">
<span class="px-sm py-xs bg-tertiary-container/10 text-tertiary-fixed rounded-full text-xs font-semibold">Batch #<%= p.getBid() %></span>
</td>
</tr>
<% 
       }
   } else {
%>
<tr>
<td colspan="5" class="px-lg py-8 text-center text-on-surface-variant">No participants found. Add one on the right!</td>
</tr>
<% } %>
</tbody>
</table>
</div>
</div>
</div>
<div class="lg:col-span-4">
<div class="glass-card rounded-xl shadow-2xl p-lg sticky top-24">
<div class="mb-lg">
<h2 class="font-headline-md text-headline-md text-on-surface mb-xs">Quick Add</h2>
<p class="text-body-sm text-on-surface-variant">Rapidly register a new gym member.</p>
</div>
<form action="add-participant" method="post" class="space-y-md">
<div class="space-y-xs">
<label class="font-label-md text-label-md text-primary-container uppercase">Full Name</label>
<input name="name" required class="w-full bg-[#0A0C10] border border-outline-variant/30 rounded-lg px-md py-sm text-on-surface focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-all outline-none" placeholder="e.g. John Doe" type="text"/>
</div>
<div class="space-y-xs">
<label class="font-label-md text-label-md text-primary-container uppercase">Phone Number</label>
<input name="phone" required class="w-full bg-[#0A0C10] border border-outline-variant/30 rounded-lg px-md py-sm text-on-surface focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-all outline-none" placeholder="+1 (555) 000-0000" type="tel"/>
</div>
<div class="space-y-xs">
<label class="font-label-md text-label-md text-primary-container uppercase">Email Address</label>
<input name="email" required class="w-full bg-[#0A0C10] border border-outline-variant/30 rounded-lg px-md py-sm text-on-surface focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-all outline-none" placeholder="john@example.com" type="email"/>
</div>
<div class="space-y-xs">
<label class="font-label-md text-label-md text-primary-container uppercase">Batch Assignment</label>
<select name="bid" required class="w-full bg-[#0A0C10] border border-outline-variant/30 rounded-lg px-md py-sm text-on-surface focus:border-primary-container focus:ring-1 focus:ring-primary-container transition-all outline-none appearance-none">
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
<div class="pt-md">
<button class="w-full bg-primary-container hover:bg-primary-container/90 text-on-primary-fixed font-headline-md text-body-md py-md rounded-lg shadow-lg shadow-primary-container/20 transition-all active:scale-[0.98]" type="submit">
                                Submit Registration
                            </button>
</div>
</form>
</div>
</div>
</div>
</main>
<footer class="max-w-container_max_width mx-auto px-margin py-xl border-t border-outline-variant/10 text-center">
<p class="text-body-sm text-on-surface-variant/40">© 2024 FunFit Pro Gym Management Ecosystem.</p>
</footer>
</body></html>
