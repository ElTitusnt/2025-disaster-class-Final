Class {
	#name : 'AllShipsTarget',
	#superclass : 'EffectTarget',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'polarity' }
AllShipsTarget >> reversed [

	^ NoShipTarget new
]

{ #category : 'private' }
AllShipsTarget >> shipsReachedWhen: aShip landsOn: aBoard [

	^ aBoard ships
]
