<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>KK-Sudoku</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            color: #fff;
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        h1 {
            font-size: 2.5em;
            color: #00ffff;
            text-shadow: 0 0 15px #00ffff;
            margin-bottom: 20px;
            text-align: center;
        }

        table {
            border-collapse: collapse;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 0 25px rgba(0, 255, 255, 0.3);
        }

        td {
            border: 1.5px solid #00ffff;
            width: 50px;
            height: 50px;
            text-align: center;
            vertical-align: middle;
            background-color: rgba(255,255,255,0.15);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        td:hover {
            transform: scale(1.1);
            box-shadow: 0 0 15px #90e0ef;
        }

        input[type="text"] {
            width: 100%;
            height: 100%;
            border: none;
            background: transparent;
            color: #fff;
            font-size: 1.4em;
            text-align: center;
            outline: none;
        }

        input[type="text"]:focus {
            background-color: rgba(144, 224, 239, 0.4);
            box-shadow: 0 0 10px #00ffff;
        }

        input[type="submit"] {
            margin-top: 20px;
            padding: 12px 25px;
            font-size: 1.2em;
            border-radius: 10px;
            border: none;
            background-color: #00ffff;
            color: #1e3c72;
            cursor: pointer;
            box-shadow: 0 0 20px rgba(0, 255, 255, 0.4);
            transition: transform 0.2s, box-shadow 0.2s;
        }

        input[type="submit"]:hover {
            transform: scale(1.05);
            box-shadow: 0 0 30px rgba(0, 255, 255, 0.6);
        }

        /* Highlight 3x3 subgrids */
        td:nth-child(3n+1) { border-left-width: 3px; }
        tr:nth-child(3n+1) td { border-top-width: 3px; }
    </style>
</head>
<body>
    <div>
        <h1>KK-Sudoku</h1>
        <form action="SolveSudokuServlet" method="POST">
            <table>
                <%
                    for (int i = 0; i < 9; i++) {
                        out.print("<tr>");
                        for (int j = 0; j < 9; j++) {
                            out.print("<td><input type='text' name='cell" + i + "_" + j + "' maxlength='1' /></td>");
                        }
                        out.print("</tr>");
                    }
                %>
            </table>
            <input type="submit" value="Start">
        </form>
    </div>
</body>
</html>
