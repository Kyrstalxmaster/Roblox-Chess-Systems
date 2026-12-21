
-- Roblox Chess Systems
-- File: src/MoveValidator.lua

local MoveValidator = {}

local function insideBoard(row, col)
    return row >= 1 and row <= 8
        and col >= 1 and col <= 8
end

function MoveValidator.isValid(board, fromRow, fromCol, toRow, toCol)
    if not insideBoard(fromRow, fromCol)
        or not insideBoard(toRow, toCol) then
        return false
    end

    local piece = board[fromRow][fromCol]

    if not piece then
        return false
    end

    if fromRow == toRow and fromCol == toCol then
        return false
    end

    local target = board[toRow][toCol]

    if target and target:sub(1, 1) == piece:sub(1, 1) then
        return false
    end

    local color = piece:sub(1, 1)
    local kind = piece:sub(2, 2)

    local rowDiff = toRow - fromRow
    local colDiff = toCol - fromCol

    if kind == "N" then
        return (math.abs(rowDiff) == 2 and math.abs(colDiff) == 1)
            or (math.abs(rowDiff) == 1 and math.abs(colDiff) == 2)
    end

    if kind == "K" then
        return math.abs(rowDiff) <= 1
            and math.abs(colDiff) <= 1
    end

    if kind == "P" then
        local direction = color == "w" and -1 or 1

        if colDiff == 0 and not target then
            if rowDiff == direction then
                return true
            end

            local startRow = color == "w" and 7 or 2

            return fromRow == startRow
                and rowDiff == direction * 2
                and not board[fromRow + direction][fromCol]
        end

        return math.abs(colDiff) == 1
            and rowDiff == direction
            and target ~= nil
    end

    local diagonal = math.abs(rowDiff) == math.abs(colDiff)
    local straight = rowDiff == 0 or colDiff == 0

    if kind == "B" then
        return diagonal
    elseif kind == "R" then
        return straight
    elseif kind == "Q" then
        return diagonal or straight
    end

    return false
end

return MoveValidator
