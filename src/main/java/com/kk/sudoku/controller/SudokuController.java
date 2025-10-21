package com.kk.sudoku.controller;

import com.kk.sudoku.service.SudokuService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.GetMapping;

import jakarta.servlet.http.HttpServletRequest;

@Controller
public class SudokuController {

    private final SudokuService sudokuService;

    public SudokuController(SudokuService sudokuService) {
        this.sudokuService = sudokuService;
    }

    @GetMapping("/")
    public String index() {
        return "index"; // Shows index.jsp
    }

    @PostMapping("/SolveSudokuServlet")
    public String validateAndSolve(HttpServletRequest request, Model model) {

        char[][] board = new char[9][9];

        // Read all cells from form
        for (int i = 0; i < 9; i++) {
            for (int j = 0; j < 9; j++) {
                String value = request.getParameter("cell" + i + "_" + j);
                board[i][j] = (value != null && !value.isEmpty()) ? value.charAt(0) : '.';
            }
        }

        // Check if the current board is valid
        boolean isValid = sudokuService.isValid(board);

        // Solve Sudoku
        char[][] solvedBoard = sudokuService.copyBoard(board);
        boolean solved = false;
        if (isValid) {
            solved = sudokuService.solve(solvedBoard);
        }

        // Pass to JSP
        model.addAttribute("initialBoard", board);
        model.addAttribute("finalBoard", solvedBoard);
        model.addAttribute("solved", solved);

        return "playSudoku"; // show playSudoku.jsp
    }
}
