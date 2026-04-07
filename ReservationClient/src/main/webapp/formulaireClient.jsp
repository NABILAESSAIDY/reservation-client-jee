<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter un Client</title>
    <link href="https://fonts.googleapis.com/css2?family=EB+Garamond:wght@600&family=Source+Sans+3:wght@400;600&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Source Sans 3', Arial, sans-serif;
            background: #fff;
            color: #222;
        }

        .page-header {
            padding: 20px 30px;
            font-size: 1.4rem;
            font-weight: bold;
        }

        .page-header span {
            color: #3b7ab5;
        }

        .error-msg {
            text-align: center;
            color: #cc0000;
            font-weight: 600;
            margin: 10px 0;
            font-size: 0.95rem;
        }

        h2 {
            text-align: center;
            color: #3b7ab5;
            font-family: 'Source Sans 3', sans-serif;
            font-size: 1.6rem;
            font-weight: 400;
            margin: 20px 0 15px;
        }

        .form-wrapper {
            max-width: 560px;
            margin: 0 auto 40px;
            border: 1px solid #ccc;
            border-radius: 4px;
            overflow: hidden;
        }

        .form-legend {
            background: #f5f5f5;
            border-bottom: 1px solid #ddd;
            padding: 12px 20px;
            font-size: 0.95rem;
            color: #555;
        }

        .form-body {
            padding: 20px;
        }

        .form-group {
            margin-bottom: 16px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            font-size: 0.9rem;
            margin-bottom: 5px;
        }

        .form-group input {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #bbb;
            border-radius: 3px;
            font-size: 0.95rem;
            outline: none;
            transition: border-color 0.2s;
        }

        .form-group input:focus {
            border-color: #3b7ab5;
        }

        .btn-submit {
            width: 100%;
            padding: 12px;
            background-color: #4cae4c;
            color: white;
            border: none;
            font-size: 1rem;
            font-weight: 600;
            border-radius: 3px;
            cursor: pointer;
            margin-top: 8px;
            transition: background 0.2s;
        }

        .btn-submit:hover { background-color: #3d9c3d; }

        .form-footer {
            background: #f9f9f9;
            border-top: 1px solid #ddd;
            text-align: center;
            padding: 12px;
            color: #c0392b;
            font-size: 0.85rem;
        }
    </style>
</head>
<body>


<%
    String error = (String) request.getAttribute("error");
    if (error != null) {
%>
    <div class="error-msg">Ooops, erreur !!! Vous devez remplir tous les champs</div>
<%
    }
%>

<h2>Ajouter un client :</h2>

<div class="form-wrapper">
 
    <div class="form-body">
        <form action="ajouterClient" method="post">
            <div class="form-group">
                <label>Nom</label>
                <input type="text" name="nom" placeholder="">
            </div>
            <div class="form-group">
                <label>Prénom</label>
                <input type="text" name="prenom" placeholder="">
            </div>
            <div class="form-group">
                <label>Téléphone</label>
                <input type="text" name="telephone" placeholder="">
            </div>
            <div class="form-group">
                <label>E-mail</label>
                <input type="email" name="email" placeholder="">
            </div>
            <button type="submit" class="btn-submit">Ajouter Client</button>
        </form>
    </div>
    <div class="form-footer">Application de gestion des réservations &copy; 2026</div>
</div>

</body>
</html>
