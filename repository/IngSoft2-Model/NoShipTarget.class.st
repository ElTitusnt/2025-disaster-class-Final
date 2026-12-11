Class {
	#name : 'NoShipTarget',
	#superclass : 'EffectTarget',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'polarity' }
NoShipTarget >> reversed [

	^ AllShipsTarget new
]

{ #category : 'private' }
NoShipTarget >> shipsReachedWhen: aShip landsOn: aBoard [

	^ OrderedCollection new
]
