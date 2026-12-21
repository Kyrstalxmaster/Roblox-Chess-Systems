
-- Roblox Chess Systems
-- File: src/Board.lua

local Board = {}

function Board.create()
    local board = {}

    local backRank = {
        "R", "N", "B", "Q",
        "K", "B", "N", "R"
    }

    for row = 1, 8 do
        board[row] = {}

        for col = 1, 8 do
            board[row][col] = nil
        end
    end

    for col = 1, 8 do
        board[1][col] = "b" .. backRank[col]
        board[2][col] = "bP"

        board[7][col] = "wP"
        board[8][col] = "w" .. backRank[col]
    end

    return board
end

function Board.getPiece(board, row, col)
    if row < 1 or row > 8 then
        return nil
    end

    if col < 1 or col > 8 then
        return nil
    end

    return board[row][col]
end

return Board
