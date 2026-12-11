Class {
	#name : 'OtherShipsTarget',
	#superclass : 'EffectTarget',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'polarity' }
OtherShipsTarget >> reversed [

	^ LandingShipTarget new
]

{ #category : 'private' }
OtherShipsTarget >> shipsReachedWhen: aShip landsOn: aBoard [

	^ aBoard ships reject: [ :each | each = aShip ]
]
