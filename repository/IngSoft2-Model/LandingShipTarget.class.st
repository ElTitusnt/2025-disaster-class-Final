Class {
	#name : 'LandingShipTarget',
	#superclass : 'EffectTarget',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'polarity' }
LandingShipTarget >> reversed [

	^ OtherShipsTarget new
]

{ #category : 'private' }
LandingShipTarget >> shipsReachedWhen: aShip landsOn: aBoard [

	^ OrderedCollection with: aShip
]
