extends Node

var score = 0
enum GameState {
	startMenu,
	notPlaying,
	playing,
	pauseScreen,
}
var gameState = GameState.startMenu
var freed_pillars: Array[Pillar] = []
