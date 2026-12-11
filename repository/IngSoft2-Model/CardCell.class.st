Class {
	#name : 'CardCell',
	#superclass : 'Cell',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
CardCell >> affect: aShip in: aBoard [

	aShip giveCard: aBoard possibleCards atRandom copy
]
