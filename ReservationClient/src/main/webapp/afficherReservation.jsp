<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Reservation" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Réservation ajoutée</title>
    <link href="https://fonts.googleapis.com/css2?family=EB+Garamond:wght@500&family=Source+Sans+3:wght@400;600&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Source Sans 3', Arial, sans-serif;
            background: #fff;
            padding: 30px;
            color: #222;
        }

        .success-msg {
            color: #2e7d32;
            font-weight: bold;
            font-size: 1rem;
            margin-bottom: 20px;
        }

        h2 {
            font-family: 'EB Garamond', Georgia, serif;
            font-size: 2rem;
            font-weight: 500;
            color: #b8860b;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }

        thead tr {
            border-bottom: 2px solid #333;
        }

        th {
            text-align: left;
            padding: 10px 14px;
            font-weight: bold;
            font-size: 0.9rem;
        }

        td {
            padding: 12px 14px;
            font-size: 0.95rem;
            border-bottom: 1px solid #eee;
        }

        .btn-back {
            display: inline-block;
            padding: 10px 20px;
            background-color: #3b7ab5;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 0.95rem;
            font-weight: 600;
            transition: background 0.2s;
        }

        .btn-back:hover { background-color: #2d5f8a; }
    </style>
</head>
<body>

<%
    String success = (String) request.getAttribute("success");
    if (success != null) {
%>
    <div class="success-msg">Client ajoutée avec succès</div>
<%
    }
    Reservation res = (Reservation) request.getAttribute("reservation");
%>

<h2>Affichage des données de la réservation :</h2>

<table>
    <thead>
        <tr>
            <th>Nom</th>
            <th>Prénom</th>
            <th>Téléphone</th>
            <th>E-mail</th>
            <th>Type</th>
            <th>Prix</th>
            <th>Vue</th>
        </tr>
    </thead>
    <tbody>
        <% if (res != null) { %>
        <tr>
            <td><%= res.getNom() %></td>
            <td><%= res.getPrenom() %></td>
            <td><%= res.getTelephone() %></td>
            <td><%= res.getEmail() %></td>
            <td><%= res.getType() %></td>
            <td><%= res.getPrix() %></td>
            <td><%= res.getVue() %></td>
        </tr>
        <% } %>
    </tbody>
</table>

<a href="formulaireReservation.jsp" class="btn-back">Retourne au formulaire d'ajout</a>

</body>
</html>
