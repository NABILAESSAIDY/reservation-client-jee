<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ajouter une Réservation</title>
    <link href="https://fonts.googleapis.com/css2?family=Source+Sans+3:wght@400;600&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            font-family: 'Source Sans 3', Arial, sans-serif;
            background: #fff;
            color: #222;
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
            font-family: 'Source Sans 3', sans-serif;
            font-size: 1.6rem;
            font-weight: 400;
            margin: 20px 0 15px;
            color: #222;
        }

        .form-wrapper {
            max-width: 560px;
            margin: 0 auto 40px;
            border: 1px solid #ccc;
            border-radius: 4px;
            overflow: hidden;
        }

        .form-legend {
            background: #d6e8f5;
            border-bottom: 1px solid #b8d4e8;
            padding: 12px 20px;
            font-size: 0.95rem;
            color: #2c5f8a;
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

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 8px 10px;
            border: 1px solid #bbb;
            border-radius: 3px;
            font-size: 0.95rem;
            outline: none;
            background: #fff;
            transition: border-color 0.2s;
        }

        .form-group input:focus,
        .form-group select:focus {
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

<h2>Ajouter une réservation :</h2>

<div class="form-wrapper">
    
    <div class="form-body">
        <form action="ajouterReservation" method="post">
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
            <div class="form-group">
                <label>Type</label>
                <select name="type">
                    <option value="single">chambre single</option>
                    <option value="double">chambre double</option>
                    <option value="suite">suite</option>
                </select>
            </div>
            <div class="form-group">
                <label>Prix</label>
                <input type="number" name="prix" placeholder="" step="0.01">
            </div>
            <div class="form-group">
                <label>Vue</label>
                <input type="text" name="vue" placeholder="">
            </div>
            <button type="submit" class="btn-submit">Ajouter Réservation</button>
        </form>
    </div>
    <div class="form-footer">Application de gestion des réservations &copy; 2026</div>
</div>

</body>
</html>
