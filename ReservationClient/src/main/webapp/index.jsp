<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Application de Gestion</title>
    <link href="https://fonts.googleapis.com/css2?family=EB+Garamond:wght@400;500&family=Source+Sans+3:wght@400;600&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }

        body {
            background-color: #eef1f5;
            font-family: 'Source Sans 3', Arial, sans-serif;
            text-align: center;
            min-height: 100vh;
        }

        h1 {
            font-family: 'EB Garamond', Georgia, serif;
            font-size: 2.6rem;
            font-weight: 400;
            color: #1a1a2e;
            padding: 60px 20px 20px;
            letter-spacing: -0.5px;
        }

        .container {
            margin-top: 60px;
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 30px;
        }

        .button {
            display: block;
            width: 380px;
            padding: 22px;
            color: white;
            font-size: 1.15rem;
            font-weight: 600;
            text-decoration: none;
            border-radius: 8px;
            transition: opacity 0.2s, transform 0.15s;
            box-shadow: 0 3px 10px rgba(0,0,0,0.15);
        }

        .button:hover {
            opacity: 0.9;
            transform: translateY(-2px);
        }

        .client     { background-color: #3b7ab5; }
        .reservation { background-color: #4cae4c; }
    </style>
</head>
<body>

<h1>Bienvenue dans l'application de gestion</h1>

<div class="container">
    <a href="formulaireClient.jsp" class="button client">Ajouter un Client</a>
    <a href="formulaireReservation.jsp" class="button reservation">Ajouter une Réservation</a>
</div>

</body>
</html>
