Class {
	#name : 'AtomicBombCell',
	#superclass : 'Cell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
AtomicBombCell >> affect: aShip in: aBoard [

	aBoard moveShipToStart: aShip
]

{ #category : 'polarity' }
AtomicBombCell >> defaultTarget [

	^ AllShipsTarget new
]
