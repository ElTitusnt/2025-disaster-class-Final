Class {
	#name : 'BlackHoleCell',
	#superclass : 'Cell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
BlackHoleCell >> affect: aShip in: aBoard [

	aShip move: -4 in: aBoard.
	aShip loseTurbine
]
