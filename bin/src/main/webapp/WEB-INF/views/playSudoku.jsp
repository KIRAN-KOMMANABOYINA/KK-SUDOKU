<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Solved Sudoku</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            color: #fff;
            margin: 0;
            padding: 20px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        h1 {
            font-size: 3em;
            margin-bottom: 30px;
            color: #00ffff;
            text-shadow: 0 0 15px #00ffff;
        }

        .boards-container {
            display: flex;
            gap: 40px;
            flex-wrap: wrap;
            justify-content: center;
        }

        .board-wrapper {
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px;
            border-radius: 20px;
            box-shadow: 0 0 30px rgba(0,255,255,0.3);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .board-wrapper:hover {
            transform: scale(1.05);
            box-shadow: 0 0 50px rgba(0,255,255,0.5);
        }

        h2 {
            color: #caf0f8;
            margin-bottom: 15px;
            text-transform: uppercase;
            letter-spacing: 2px;
        }

        table {
            border-collapse: collapse;
            border-radius: 15px;
            overflow: hidden;
        }

        td {
            border: 1.5px solid #00ffff;
            width: 50px;
            height: 50px;
            font-size: 1.4em;
            font-weight: bold;
            text-align: center;
            vertical-align: middle;
            color: #fff;
            background-color: rgba(255,255,255,0.15);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        td:hover {
            transform: scale(1.1);
            box-shadow: 0 0 15px #90e0ef;
        }

        /* Highlight 3x3 subgrids */
        td:nth-child(3n+1) { border-left-width: 3px; }
        tr:nth-child(3n+1) td { border-top-width: 3px; }

        .solved-board td {
            animation: pulse 1.5s infinite alternate;
        }

        @keyframes pulse {
            0% { box-shadow: 0 0 10px #00ffff; transform: scale(1); }
            100% { box-shadow: 0 0 20px #90e0ef; transform: scale(1.05); }
        }

        .status {
            margin-top: 30px;
            font-size: 1.4em;
            padding: 15px 25px;
            border-radius: 10px;
            text-align: center;
            background: #00ffff;
            color: #1e3c72;
            box-shadow: 0 0 30px rgba(0,255,255,0.5);
        }

        .status.unsolved {
            background: #90e0ef;
            color: #1e3c72;
            box-shadow: 0 0 30px rgba(144,224,239,0.5);
        }

        .play-again {
            margin-top: 20px;
            padding: 12px 25px;
            font-size: 1.2em;
            border-radius: 10px;
            border: none;
            background-color: #00ffff;
            color: #1e3c72;
            cursor: pointer;
            box-shadow: 0 0 20px rgba(0,255,255,0.4);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        .play-again:hover {
            transform: scale(1.05);
            box-shadow: 0 0 30px rgba(0,255,255,0.6);
        }

    </style>
</head>
<body>

<h1>Sudoku Puzzle</h1>

<%
    char[][] initialBoard = (char[][]) request.getAttribute("initialBoard");
    char[][] finalBoard = (char[][]) request.getAttribute("finalBoard");
    boolean solved = (boolean) request.getAttribute("solved");
%>

<div class="boards-container">

    <div class="board-wrapper">
        <h2>Original Board</h2>
        <table>
            <% for (int i = 0; i < 9; i++) { %>
                <tr>
                    <% for (int j = 0; j < 9; j++) { %>
                        <td><%= initialBoard[i][j] == '.' ? "&nbsp;" : initialBoard[i][j] %></td>
                    <% } %>
                </tr>
            <% } %>
        </table>
    </div>

    <div class="board-wrapper">
        <h2>Solved Board</h2>
        <table class="solved-board">
            <% for (int i = 0; i < 9; i++) { %>
                <tr>
                    <% for (int j = 0; j < 9; j++) { %>
                        <td><%= finalBoard[i][j] == '.' ? "&nbsp;" : finalBoard[i][j] %></td>
                    <% } %>
                </tr>
            <% } %>
        </table>
    </div>

</div>

<div class="status <%= solved ? "" : "unsolved" %>">
    <%= solved ? "Congratulations! Sudoku solved successfully." : "Unable to solve the Sudoku puzzle. Please enter correct values." %>
</div>

<form action="<%=request.getContextPath()%>/" method="get">
    <input type="submit" value="Play Again" class="play-again" />
</form>

</body>
</html>
