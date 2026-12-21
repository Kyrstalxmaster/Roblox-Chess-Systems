
local Board = require(script.Parent.Parent.src.Board)
local MoveValidator = require(script.Parent.Parent.src.MoveValidator)

return function()
    describe("Chess Board", function()

        it("should create 32 pieces", function()
            local board = Board.create()
            local count = 0

            for row = 1, 8 do
                for col = 1, 8 do
                    if board[row][col] then
                        count += 1
                    end
                end
            end

            expect(count).to.equal(32)
        end)

    end)

    describe("Move Validator", function()

        it("should allow a knight to jump", function()
            local board = Board.create()

            expect(
                MoveValidator.isValid(board, 8, 2, 6, 3)
            ).to.equal(true)
        end)

        it("should allow a pawn to move two squares initially", function()
            local board = Board.create()

            expect(
                MoveValidator.isValid(board, 7, 5, 5, 5)
            ).to.equal(true)
        end)

        it("should prevent a rook moving through pieces", function()
            local board = Board.create()

            expect(
                MoveValidator.isValid(board, 8, 1, 6, 1)
            ).to.equal(false)
        end)

        it("should allow capturing an enemy piece", function()
            local board = Board.create()
            board[6][3] = "bP"

            expect(
                MoveValidator.isValid(board, 8, 2, 6, 3)
            ).to.equal(true)
        end)

    end)
end
