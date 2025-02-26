extends Sprite2D


const BOARD_SIZE = 23
const CELL_WIDTH = 72
#const CELL_WIDTHP = 72

const TEXTURE_HOLDER = preload("res://scenes/texture_holder.tscn")

const GIN_SHOU_64 = preload("res://assets/shogi pieces/64x64/GinShou64.png")
const GYOKU_SHOU_64 = preload("res://assets/shogi pieces/64x64/GyokuShou64.png")
const HI_SHA_64 = preload("res://assets/shogi pieces/64x64/HiSha64.png")
const HO_HEI_FU_64 = preload("res://assets/shogi pieces/64x64/HoHei(Fu)64.png")
const KAKU_GYOU_64 = preload("res://assets/shogi pieces/64x64/KakuGyou64.png")
const KEI_MA_64 = preload("res://assets/shogi pieces/64x64/KeiMa64.png")
const KIN_SHOU_64 = preload("res://assets/shogi pieces/64x64/KinShou64.png")
const KYOU_SHA_64 = preload("res://assets/shogi pieces/64x64/KyouSha64.png")
const NARI_GIN_64 = preload("res://assets/shogi pieces/64x64/NariGin64.png")
const NARI_KEI_64 = preload("res://assets/shogi pieces/64x64/NariKei64.png")
const NARI_KYOU_64 = preload("res://assets/shogi pieces/64x64/NariKyou64.png")
const OU_SHOU_64 = preload("res://assets/shogi pieces/64x64/OuShou64.png")
const REV_GIN_SHOU_64 = preload("res://assets/shogi pieces/64x64/Rev_GinShou64.png")
const REV_GYOKU_SHOU_64 = preload("res://assets/shogi pieces/64x64/Rev_GyokuShou64.png")
const REV_HI_SHA_64 = preload("res://assets/shogi pieces/64x64/Rev_HiSha64.png")
const REV_HO_HEI_FU_64 = preload("res://assets/shogi pieces/64x64/Rev_HoHei(Fu)64.png")
const REV_KAKU_GYOU_64 = preload("res://assets/shogi pieces/64x64/Rev_KakuGyou64.png")
const REV_KEI_MA_64 = preload("res://assets/shogi pieces/64x64/Rev_KeiMa64.png")
const REV_KIN_SHOU_64 = preload("res://assets/shogi pieces/64x64/Rev_KinShou64.png")
const REV_KYOU_SHA_64 = preload("res://assets/shogi pieces/64x64/Rev_KyouSha64.png")
const REV_NARI_GIN_64 = preload("res://assets/shogi pieces/64x64/Rev_NariGin64.png")
const REV_NARI_KEI_64 = preload("res://assets/shogi pieces/64x64/Rev_NariKei64.png")
const REV_NARI_KYOU_64 = preload("res://assets/shogi pieces/64x64/Rev_NariKyou64.png")
const REV_OU_SHOU_64 = preload("res://assets/shogi pieces/64x64/Rev_OuShou64.png")
const REV_RYU_OU_64 = preload("res://assets/shogi pieces/64x64/Rev_RyuOu64.png")
const REV_RYUU_MA_64 = preload("res://assets/shogi pieces/64x64/Rev_RyuuMa64.png")
const REV_TO_KIN_64 = preload("res://assets/shogi pieces/64x64/Rev_ToKin64.png")
const RYU_OU_64 = preload("res://assets/shogi pieces/64x64/RyuOu64.png")
const RYUU_MA_64 = preload("res://assets/shogi pieces/64x64/RyuuMa64.png")
const TO_KIN_64 = preload("res://assets/shogi pieces/64x64/ToKin64.png")

const PIECE_MOVE_V_3 = preload("res://assets/piece_move_v3.png")
const PIECE_MOVE_ENEMY_OPACITY_25 = preload("res://assets/piece_move_enemy_opacity_25.png")
const GOTE_TURN = preload("res://assets/gote.png")
const SENTE_TURN = preload("res://assets/sente.png")


@onready var promote_panel: PanelContainer = $Control/PromotePanel
@onready var yes_button: Button = $Control/PromotePanel/VBoxContainer/HBoxContainer/YesButton
@onready var no_button: Button = $Control/PromotePanel/VBoxContainer/HBoxContainer/NoButton
@onready var pieces: Node2D = $Pieces
@onready var turn: Sprite2D = $Turn
@onready var dots: Node2D = $Dots
@onready var timer: Timer = $Timer

var board: Array
var tempBoard: Array

var isShowingPanel: bool = false
var isDroppingPiece: bool = false
var sente: bool = true
var state: bool = false

var moves = []
var enemy_pos = []
var current_sente_pieces = [1,1,1,1,1,1,1,1,1,2,2,3,3,4,4,5,5,6,7,8]
var current_gote_pieces = [-1,-1,-1,-1,-1,-1,-1,-1,-1,-2,-2,-3,-3,-4,-4,-5,-5,-6,-7,-8]

var osho_pos: Vector2
var gyokusho_pos: Vector2
var selected_piece: Vector2
var promotion_pos: Vector2
var turn_sprite_pos = Vector2(-413,269)

func _ready() -> void:
	board.append([0,0,0,0,0,0,0,2,3,4,5,8,5,4,3,2,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,6,0,0,0,0,0,7,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,-7,0,0,0,0,0,-6,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,-2,-3,-4,-5,-8,-5,-4,-3,-2,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	
	#Check checkmate board
	############## 				1,2,3,4,5,6,7,8,9
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]) #A
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]) #B
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]) #C
	#board.append([0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0]) #D
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0]) #E
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]) #F
	#board.append([0,0,0,0,0,0,0,0,0,5,7,-8,0,0,0,0,0,0,0,0,0,0,0]) #G
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,5,6,0,0,0,0,0,0,0,0,0]) #H
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,11,0,0,0,0,0,0,0,0,0,0]) #I
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	#board.append([0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
	
	for x in range(23):
		var row = []
		for y in range(23):
			row.append(0)
		tempBoard.append(row);

	make_temp_board()
	
	osho_pos = find_index_in_array(8,board)
	gyokusho_pos = find_index_in_array(-8,board)
	
	if sente: print("Turn: Sente")
	else: print("Turn: Gote")
	
	display_board()
	
func _on_timer_timeout() -> void:
	get_tree().reload_current_scene()

func _input(event: InputEvent) -> void:
	#if event.is_action_pressed("change_turn"):
		#sente = !sente
	if !isShowingPanel:
		if event is InputEventMouseButton and event.is_pressed():
			if event.button_index == MOUSE_BUTTON_LEFT:
				var checkMousePos = mouse_pos()
				
				if checkMousePos == "isOut": 
					return
				elif checkMousePos == "senteBoard":
					print("Sente Board")
					
					isDroppingPiece = true
					var xCord = snapped(get_global_mouse_position().x, 0) / CELL_WIDTH
					var yCord = abs(snapped(get_global_mouse_position().y, 0)) / CELL_WIDTH
					
					if !state && (sente && board[yCord][xCord] > 0 || !sente && board[yCord][xCord] < 0):
						selected_piece = Vector2(yCord,xCord)
						
						print("Current Piece: " + get_pieces_name(board[yCord][xCord]))
						
						show_drop_options()
						state = true
					elif state: 
						set_move(yCord,xCord)
					
				elif checkMousePos == "goteBoard":
					print("Gote Board")
					
					isDroppingPiece = true
					var xCord = snapped(get_global_mouse_position().x, 0) / CELL_WIDTH
					var yCord = abs(snapped(get_global_mouse_position().y, 0)) / CELL_WIDTH
					
					if !state && (sente && board[yCord][xCord] > 0 || !sente && board[yCord][xCord] < 0):
						selected_piece = Vector2(yCord,xCord)
						
						print("Current Piece: " + get_pieces_name(board[yCord][xCord]))
						
						show_drop_options()
						state = true
					elif state: 
						set_move(yCord,xCord)
					
				elif checkMousePos == "mainBoard":
					
					var xCord = snapped(get_global_mouse_position().x, 0) / CELL_WIDTH
					var yCord = abs(snapped(get_global_mouse_position().y, 0)) / CELL_WIDTH
					
					if !state && (sente && board[yCord][xCord] > 0 || !sente && board[yCord][xCord] < 0):
						selected_piece = Vector2(yCord,xCord)
						
						print("Current Piece: " + get_pieces_name(board[yCord][xCord]))
						print("Current Cord: " + str(xCord) + "(x), " + str(yCord)+"(y)")
						
						show_options()
						state = true
					elif state: 
						set_move(yCord,xCord)

func mouse_pos():
	if get_global_mouse_position().x < 1153 && get_global_mouse_position().x > 505 && get_global_mouse_position().y < 0 && get_global_mouse_position().y > -650:
		return "mainBoard"
	elif get_global_mouse_position().x > 1225 && get_global_mouse_position().x < 1657 && get_global_mouse_position().y < 0 && get_global_mouse_position().y > -217:
		return "senteBoard"
	elif get_global_mouse_position().x > 0 && get_global_mouse_position().x < 433 && get_global_mouse_position().y < -432 && get_global_mouse_position().y > -650:
		return "goteBoard"
	else:
		return "isOut"

func display_board():
	for child in pieces.get_children():
		child.queue_free()
	
	for i in BOARD_SIZE:
		for j in BOARD_SIZE:
			var holder = TEXTURE_HOLDER.instantiate()
			pieces.add_child(holder)
			#holder.global_position = Vector2(j * CELL_WIDTHP - (CELL_WIDTHP*4), -i * CELL_WIDTHP + (CELL_WIDTHP*4))
			@warning_ignore("integer_division")
			holder.global_position = Vector2(j * CELL_WIDTH + (CELL_WIDTH/2 + 1), -i * CELL_WIDTH - (CELL_WIDTH/2 + 1))
			match board[i][j]:
				1: holder.texture = HO_HEI_FU_64       # Pawn
				11: holder.texture = TO_KIN_64         # Promoted Pawn
				2: holder.texture = KYOU_SHA_64        # Lance
				22: holder.texture = NARI_KYOU_64      # Promoted Lance
				3: holder.texture = KEI_MA_64          # Knight
				33: holder.texture = NARI_KEI_64       # Promoted Knight
				4: holder.texture = GIN_SHOU_64        # Silver General
				44: holder.texture = NARI_GIN_64       # Promoted Silver General
				5: holder.texture = KIN_SHOU_64        # Gold General
				6: holder.texture = KAKU_GYOU_64       # Bishop
				66: holder.texture = RYUU_MA_64        # Promoted Bishop
				7: holder.texture = HI_SHA_64          # Rook
				77: holder.texture = RYU_OU_64         # Promoted Rook
				8: holder.texture = OU_SHOU_64         # King
				0: holder.texture = null #\----------------------------------------/#
				-1: holder.texture = REV_HO_HEI_FU_64  # Pawn
				-11: holder.texture = REV_TO_KIN_64    # Promoted Pawn
				-2: holder.texture = REV_KYOU_SHA_64   # Lance
				-22: holder.texture = REV_NARI_KYOU_64 # Promoted Lance
				-3: holder.texture = REV_KEI_MA_64     # Knight
				-33: holder.texture = REV_NARI_KEI_64  # Promoted Knight
				-4: holder.texture = REV_GIN_SHOU_64   # Silver General
				-44: holder.texture = REV_NARI_GIN_64  # Promoted Silver General
				-5: holder.texture = REV_KIN_SHOU_64   # Gold General
				-6: holder.texture = REV_KAKU_GYOU_64  # Bishop
				-66: holder.texture = REV_RYUU_MA_64   # Promoted Bishop
				-7: holder.texture = REV_HI_SHA_64     # Rook
				-77: holder.texture = REV_RYU_OU_64    # Promoted Rook
				-8: holder.texture = REV_GYOKU_SHOU_64 # King
	
	if sente: 
		turn.position = turn_sprite_pos
		turn.texture = SENTE_TURN
	else: 
		turn.position = Vector2(-413 + 835,269 - 535)
		turn.texture = GOTE_TURN

func show_options():
	moves = get_moves()
	if moves == []:
		state = false
		return
	show_dots()

func show_drop_options():
	moves = get_drop_moves()
	if moves == []:
		state = false
		return
	enemy_pos.clear()
	show_dots()

func show_dots():

	for i in moves:
		var holder = TEXTURE_HOLDER.instantiate()
		dots.add_child(holder)
		holder.texture = PIECE_MOVE_V_3
		
		@warning_ignore("integer_division")
		var dotPos = Vector2(i.y * CELL_WIDTH + (CELL_WIDTH/2 + 1), -i.x * CELL_WIDTH - (CELL_WIDTH/2 + 1))
		
		if !enemy_pos.is_empty():
			
			var cordX = snapped(dotPos.x, 0) / CELL_WIDTH
			var cordY = abs(snapped(dotPos.y, 0)) / CELL_WIDTH
			
			var enemyCord = Vector2(cordY,cordX)
			
			if(enemy_pos.has(enemyCord)):
				holder.texture = PIECE_MOVE_ENEMY_OPACITY_25
				enemy_pos.erase(enemyCord)

		holder.global_position = dotPos

func get_moves():
	var _moves = []
	match board[selected_piece.x][selected_piece.y]:
		1: _moves = get_fuhyo_moves()
		2: _moves = get_kyosha_moves()
		3: _moves = get_keima_moves()
		4: _moves = get_ginsho_moves()
		5: _moves = get_kinsho_moves()
		6: _moves = get_kakugyo_moves()
		7: _moves = get_hisha_moves()
		8: _moves = get_osho_moves()
		11: _moves = get_promoted_moves()
		22: _moves = get_promoted_moves()
		33: _moves = get_promoted_moves()
		44: _moves = get_promoted_moves()
		66: _moves = get_ryuuma_moves()
		77: _moves = get_ryuou_moves()
#-----------------------------------------------------------------#
		-1: _moves = get_rev_fuhyo_moves()
		-2: _moves = get_rev_kyosha_moves()
		-3: _moves = get_rev_keima_moves()
		-4: _moves = get_rev_ginsho_moves()
		-5: _moves = get_rev_kinsho_moves()
		-6: _moves = get_kakugyo_moves()
		-7: _moves = get_hisha_moves()
		-8: _moves = get_osho_moves()
		-11: _moves = get_rev_promoted_moves()
		-22: _moves = get_rev_promoted_moves()
		-33: _moves = get_rev_promoted_moves()
		-44: _moves = get_rev_promoted_moves()
		-66: _moves = get_ryuuma_moves()
		-77: _moves = get_ryuou_moves()
		
	return _moves

func delete_dots():
	for child in dots.get_children():
		child.queue_free()

func set_move(yCord, xCord):	
	if (selected_piece.x != yCord || selected_piece.y != xCord) && (sente && board[yCord][xCord] > 0 || !sente && board[yCord][xCord] < 0):
		delete_dots()
		selected_piece = Vector2(yCord, xCord)
		print("")
		print("Current Piece: " + get_pieces_name(board[yCord][xCord]))
		print("Current Cord: " + str(yCord) + ", " + str(xCord))
		show_options()
		state = true
	else:
		for i in moves:
			if i.x == yCord && i.y == xCord:
				var pieceIndex = board[selected_piece.x][selected_piece.y]
				var targetPieceIndex 
				
				print("Last Moving Piece: " + get_pieces_name(pieceIndex))
				print("Current Cord: " + str(i.y) + "(x), " + str(i.x)+"(y)")
				print("")
				
				match pieceIndex:
					1: targetPieceIndex = sente_promoted_condition(i, pieceIndex, yCord, xCord)
					2: targetPieceIndex = sente_promoted_condition(i, pieceIndex, yCord, xCord)
					3: targetPieceIndex = sente_promoted_condition(i, pieceIndex, yCord, xCord)
					4: targetPieceIndex = sente_promoted_condition(i, pieceIndex, yCord, xCord)
					6: targetPieceIndex = sente_promoted_condition(i, pieceIndex, yCord, xCord)
					7: targetPieceIndex = sente_promoted_condition(i, pieceIndex, yCord, xCord)
					5: targetPieceIndex = 5
					8: targetPieceIndex = 8
					11: targetPieceIndex = 11
					22: targetPieceIndex = 22
					33: targetPieceIndex = 33
					44: targetPieceIndex = 44
					66: targetPieceIndex = 66
					77: targetPieceIndex = 77
	#-----------------------------------------------------------------------------#
					-1: targetPieceIndex = gote_promoted_condition(i, pieceIndex, yCord, xCord)
					-2: targetPieceIndex = gote_promoted_condition(i, pieceIndex, yCord, xCord)
					-3: targetPieceIndex = gote_promoted_condition(i, pieceIndex, yCord, xCord)
					-4: targetPieceIndex = gote_promoted_condition(i, pieceIndex, yCord, xCord)
					-6: targetPieceIndex = gote_promoted_condition(i, pieceIndex, yCord, xCord)
					-7: targetPieceIndex = gote_promoted_condition(i, pieceIndex, yCord, xCord)
					-5: targetPieceIndex = -5
					-8: targetPieceIndex = -8
					-11: targetPieceIndex = -11
					-22: targetPieceIndex = -22
					-33: targetPieceIndex = -33
					-44: targetPieceIndex = -44
					-66: targetPieceIndex = -66
					-77: targetPieceIndex = -77
				
				if abs(board[yCord][xCord]) == 8:
					if sente:
						print("Sente Win!")
						timer.start()
					else:
						print("Gote Win!")
						timer.start()
				
				var takenPieceIndex = board[yCord][xCord]
				
				board[yCord][xCord] = targetPieceIndex
				board[selected_piece.x][selected_piece.y] = 0
				
				if abs(targetPieceIndex) == 8:
					osho_pos = find_index_in_array(8,board)
					gyokusho_pos = find_index_in_array(-8,board)
					
					print("Osho Pos: " + str(osho_pos));
					print("Gyokusho Pos: " + str(gyokusho_pos))
					print()
					
				is_checkmate()
				
				make_temp_board()
				
				update_pieces_state(takenPieceIndex, "taken")
				display_taken_piece(takenPieceIndex)
				
				if isDroppingPiece:
					update_pieces_state(pieceIndex, "droped")
					isDroppingPiece = !isDroppingPiece
				
				print(str("Sente Pieces: " + str(current_sente_pieces)))
				print(str("Gote Pieces: " + str(current_gote_pieces)))
				print()
				
				sente = !sente
				
				#if !isDroppingPiece:
					#sente = !sente
				
				if sente: print("Turn: Sente")
				else: print("Turn: Gote")
				
				display_board()
				break
		delete_dots()
		state = false
		
		#if !isShowingPanel:
			#delete_dots()
			#state = false

func update_pieces_state(pieceIndex, condition):
	if pieceIndex == 0:
		pass
	elif condition == "taken":
		if pieceIndex > 0:
				current_sente_pieces.erase(pieceIndex)
		else:
				current_gote_pieces.erase(pieceIndex)
	elif condition == "promoted":
		if pieceIndex > 0:
			current_sente_pieces.append(pieceIndex)
			current_sente_pieces.erase(pieceIndex/11)
		else:
			current_gote_pieces.append(pieceIndex)
			current_gote_pieces.erase(pieceIndex/11)
	elif condition == "droped":
		if pieceIndex > 0:
			current_sente_pieces.append(pieceIndex)
		else:
			current_gote_pieces.append(pieceIndex)

func display_taken_piece(takenPieceIndex):
	
	if takenPieceIndex > 10 || takenPieceIndex <-10:
		takenPieceIndex = takenPieceIndex / (-11)
	else:
		takenPieceIndex = -1 * takenPieceIndex
	
	if !takenPieceIndex == 0:
		if sente:
			
			var isDisplay = false
			
			for i in range (2, -1, -1):
				for j in range(17,23):
					if board[i][j] == 0:
						board[i][j] = takenPieceIndex
						isDisplay = true
						
					if isDisplay: break
					
				if isDisplay: break
		else:
			
			var isDisplay = false
			
			for i in range (6, 9):
				for j in range(5, -1, -1):
					if board[i][j] == 0:
						board[i][j] = takenPieceIndex
						isDisplay = true
						
					if isDisplay: break
					
				if isDisplay: break

func sente_promoted_condition(i, pieceIndex: int, yCord, xCord):
	if !isDroppingPiece:
		if i.x == 8 && (pieceIndex == 1 || pieceIndex == 2 || pieceIndex == 3):
			pieceIndex = pieceIndex * 11
			update_pieces_state(pieceIndex, "promoted")
		
		elif i.x == 7 && pieceIndex == 3:
			pieceIndex = 33
			update_pieces_state(pieceIndex, "promoted")
			
		elif i.x == 8 || i.x == 7 || i.x == 6 || selected_piece.x == 8 || selected_piece.x == 7 || selected_piece.x == 6:
			print("Sente can be promoted")
			promotion_pos = Vector2(xCord,yCord)
			showPromoteOptions()
	
	return pieceIndex

func gote_promoted_condition(i, pieceIndex: int, yCord, xCord):
	if !isDroppingPiece:
		if i.x == 0 && (pieceIndex == -1 || pieceIndex == -2 || pieceIndex == -3):
			pieceIndex = pieceIndex * 11
		
		elif i.x == 1 && pieceIndex == -3:
			pieceIndex = -33
		
		elif i.x == 0 || i.x == 1 || i.x == 2 || selected_piece.x == 0 || selected_piece.x == 1 || selected_piece.x == 2:
			print("Gote can be promoted")
			promotion_pos = Vector2(xCord,yCord)
			showPromoteOptions()

	return pieceIndex

func showPromoteOptions():
	var mousePos = get_global_mouse_position() + Vector2(1, -58)
	promote_panel.global_position = mousePos
	promote_panel.visible = 1
	isShowingPanel = true

func _on_yes_button_pressed() -> void:
	var pieceIndex = board[promotion_pos.y][promotion_pos.x]
	board[promotion_pos.y][promotion_pos.x] = pieceIndex * 11
	
	update_pieces_state(board[promotion_pos.y][promotion_pos.x], "promoted")
	
	print("This piece will promote!")
	print("Promote At: " + str(promotion_pos))
	print("Piece Index: " + str(pieceIndex))
	print("Promoted Piece Index:" + str(board[promotion_pos.y][promotion_pos.x]))
	print(str(current_sente_pieces))
	print(str(current_gote_pieces))
	
	promote_panel.visible = 0
	isShowingPanel = false
	promotion_pos = Vector2.ZERO
	display_board()

func _on_no_button_pressed() -> void:
	var pieceIndex = board[promotion_pos.y][promotion_pos.x]
	print("This piece will not promote!")
	print("Piece Index: " + str(pieceIndex))
	
	promote_panel.visible = 0
	isShowingPanel = false
	promotion_pos = Vector2.ZERO
	display_board()

func is_valid_postion(pos: Vector2):
	#print(pos)
	if pos.x >= 0 && pos.x < 9 && pos.y >= 7 && pos.y < 16:
		return true
	else:
		return false

func is_empty(pos: Vector2):
	
	if board[pos.x][pos.y] == 0:
		return true
	else:
		return false

func is_empty_temp(pos: Vector2):
	if tempBoard[pos.x][pos.y] == 0:
		return true
	else:
		return false

func is_enemy(pos: Vector2):
	if sente && board[pos.x][pos.y] < 0 || !sente && board[pos.x][pos.y] > 0:
		enemy_pos.append(pos)
		return true
	else:
		return false

func is_enemy_temp(pos: Vector2):
	if sente && tempBoard[pos.x][pos.y] < 0 || !sente && tempBoard[pos.x][pos.y] > 0:
		enemy_pos.append(pos)
		return true
	else:
		return false

func is_checkmate():
	make_temp_board()
	
	var _moves = []
	var directions = [Vector2(1,0),Vector2(-1,0),Vector2(0,1),Vector2(0,-1),Vector2(1,1),Vector2(-1,1),Vector2(1,-1),Vector2(-1,-1)]

	if(sente):
		for i in directions:
			var pos = osho_pos + i
			if  is_valid_postion(pos):
				if is_empty_temp(pos): _moves.append(pos)
				elif is_enemy_temp(pos):
					_moves.append(pos)
		
		for i in _moves:
			tempBoard[i.x][i.y] = 8
			
		for row in tempBoard:
			print(row)
		print()
	elif(!sente):
		for i in directions:
			var pos = gyokusho_pos + i
			if  is_valid_postion(pos):
				if is_empty_temp(pos): _moves.append(pos)
				elif is_enemy_temp(pos):
					_moves.append(pos)
		
		for i in _moves:
			tempBoard[i.x][i.y] = 8
			
		for row in tempBoard:
			print(row)
		print()

func get_drop_moves():
	var _moves = []
	var selectedPieceIndex = board[selected_piece.x][selected_piece.y]
	var columns_has_fuhyo = []
	var unavailDropKyoshaAndFuhyoZone
	var unavailDropKeimaZone = []
	
	var fuhyoIndex
	var kyoshaIndex
	var keimaIndex
	
	if sente:
		fuhyoIndex = 1
		kyoshaIndex = 2
		keimaIndex = 3
		unavailDropKyoshaAndFuhyoZone = 8
		unavailDropKeimaZone.append(7)
		unavailDropKeimaZone.append(8)
	else:
		fuhyoIndex = -1
		kyoshaIndex = -2
		keimaIndex = -3
		unavailDropKyoshaAndFuhyoZone = 0
		unavailDropKeimaZone.append(1)
		unavailDropKeimaZone.append(0)
	
	for i in range(0,9):
		for j in range(7,16):
			if board[i][j] == fuhyoIndex:
				columns_has_fuhyo.append(j)

	for i in range(0,9):
		for j in range(7,16):
			if board[i][j] == 0:
				if selectedPieceIndex == fuhyoIndex:
					if !columns_has_fuhyo.has(j) && i != unavailDropKyoshaAndFuhyoZone:
						_moves.append(Vector2(i,j))
				elif selectedPieceIndex == kyoshaIndex:
					if i != unavailDropKyoshaAndFuhyoZone:
						_moves.append(Vector2(i,j))
				elif selectedPieceIndex == keimaIndex:
					if i != unavailDropKeimaZone[0] && i != unavailDropKeimaZone[1]:
						_moves.append(Vector2(i,j))
				else:
					_moves.append(Vector2(i,j))

	return _moves

func get_fuhyo_moves():
	var _moves = []
	var directions = [Vector2(1,0)]

	for i in directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_rev_fuhyo_moves():
	var _moves = []
	var directions = [Vector2(-1,0)]

	for i in directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_kyosha_moves():
	var _moves = []
	var directions = [Vector2(1,0)]

	for i in directions:
		var pos = selected_piece
		pos += i
		while  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
				break
			else: 
				break
			pos += i
	
	return _moves

func get_rev_kyosha_moves():
	var _moves = []
	var directions = [Vector2(-1,0)]

	for i in directions:
		var pos = selected_piece
		pos += i
		while  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
				break
			else: 
				break
			pos += i
	
	return _moves

func get_keima_moves():
	var _moves = []
	var directions = [Vector2(2,1),Vector2(2,-1)]

	for i in directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_rev_keima_moves():
	var _moves = []
	var directions = [Vector2(-2,1),Vector2(-2,-1)]

	for i in directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_ginsho_moves():
	var _moves = []
	var directions = [Vector2(1,0),Vector2(1,1),Vector2(-1,1),Vector2(1,-1),Vector2(-1,-1)]

	for i in directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_rev_ginsho_moves():
	var _moves = []
	var directions = [Vector2(-1,0),Vector2(1,1),Vector2(-1,1),Vector2(1,-1),Vector2(-1,-1)]

	for i in directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_kinsho_moves():
	var _moves = []
	var directions = [Vector2(1,0),Vector2(-1,0),Vector2(0,1),Vector2(0,-1),Vector2(1,1),Vector2(1,-1)]

	for i in directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_promoted_moves():
	return get_kinsho_moves()

func get_rev_kinsho_moves():
	var _moves = []
	var directions = [Vector2(1,0),Vector2(-1,0),Vector2(0,1),Vector2(0,-1),Vector2(-1,1),Vector2(-1,-1)]

	for i in directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_rev_promoted_moves():
	return get_rev_kinsho_moves()

func get_hisha_moves():
	var _moves = []
	var directions = [Vector2(0,1), Vector2(0,-1), Vector2(1,0), Vector2(-1, 0)]

	for i in directions:
		var pos = selected_piece
		pos += i
		while  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
				break
			else: 
				break
			pos += i
	
	return _moves

func get_ryuou_moves():
	var _moves = []
	var directions = [Vector2(0,1), Vector2(0,-1), Vector2(1,0), Vector2(-1, 0)]
	var promoted_directions = [Vector2(1,1), Vector2(1,-1), Vector2(-1,1), Vector2(-1, -1)]

	for i in directions:
		var pos = selected_piece
		pos += i
		while  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
				break
			else: 
				break
			pos += i
	
	for i in promoted_directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_kakugyo_moves():
	var _moves = []
	var directions = [Vector2(1,1), Vector2(1,-1), Vector2(-1,1), Vector2(-1, -1)]
	
	for i in directions:
		var pos = selected_piece
		pos += i
		while  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
				break
			else: 
				break
			pos += i
	
	return _moves
	
func get_ryuuma_moves():
	var _moves = []
	var directions = [Vector2(1,1), Vector2(1,-1), Vector2(-1,1), Vector2(-1, -1)]
	var promoted_directions = [Vector2(0,1), Vector2(0,-1), Vector2(1,0), Vector2(-1, 0)]
	
	for i in directions:
		var pos = selected_piece
		pos += i
		while  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
				break
			else: 
				break
			pos += i
	
	for i in promoted_directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_osho_moves():
	var _moves = []
	var directions = [Vector2(1,0),Vector2(-1,0),Vector2(0,1),Vector2(0,-1),Vector2(1,1),Vector2(-1,1),Vector2(1,-1),Vector2(-1,-1)]

	for i in directions:
		var pos = selected_piece + i
		if  is_valid_postion(pos):
			if is_empty(pos): _moves.append(pos)
			elif is_enemy(pos):
				_moves.append(pos)
	
	return _moves

func get_pieces_name(pieceIndex):
	var pieceName = ""
	
	match abs(pieceIndex):
		1: pieceName = "Fuhyo"
		2: pieceName = "Kyosha"
		3: pieceName = "Keima"
		4: pieceName = "Ginsho"
		5: pieceName = "Kinsho"
		6: pieceName = "Kakugyo"
		7: pieceName = "Hisha"
		
		8: if pieceIndex > 0: pieceName = "Osho" 
		else: pieceName = "Gyokusho"
		
		11: pieceName = "Tokin"
		22: pieceName = "Narikyo"
		33: pieceName = "Narikei"
		44: pieceName = "Narigin"
		66: pieceName = "Ryuuma"
		77: pieceName = "Ryuou"
	
	return pieceName

func find_index_in_array(Index, aArray: Array):
	
	for y in range(aArray.size()):
		for x in range(aArray.size()):
			if aArray[y][x] == Index: 
				return Vector2(y,x)

func make_temp_board():
	for x in range(23):
		for y in range(23):
			tempBoard[x][y] = board[x][y]
