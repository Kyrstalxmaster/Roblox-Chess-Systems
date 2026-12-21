
-- Roblox Chess Systems
-- File: src/Game.lua

local Board = require(script.Parent.Board)
local MoveValidator = require(script.Parent.MoveValidator)

local Game = {}
Game.__index = Game

function Game.new()
    local self = setmetatable({}, Game)

    self.board = Board.create()
    self.currentTurn = "w"
    self.moveCount = 0

    return self
end

function Game:move(fromRow, fromCol, toRow, toCol)
    local piece = self.board[fromRow]
        and self.board[fromRow][fromCol]

    if not piece then
        return false, "No piece at starting position"
    end

    if piece:sub(1, 1) ~= self.currentTurn then
        return false, "Not your turn"
    end

    if not MoveValidator.isValid(
        self.board,
        fromRow,
        fromCol,
        toRow,
        toCol
    ) then
        return false, "Invalid move"
    end

    self.board[toRow][toCol] = piece
    self.board[fromRow][fromCol] = nil

    self.moveCount += 1
    self.currentTurn = self.currentTurn == "w" and "b" or "w"

    return true, "Move successful"
end

return Game
