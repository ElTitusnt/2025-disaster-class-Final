Class {
	#name : 'HyperGravityCell',
	#superclass : 'Cell',
	#instVars : [
		'requiredRoll'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
HyperGravityCell class >> requiringMinimumRoll: aNumber [

	^ self new initializeWithRequiredRoll: aNumber
]

{ #category : 'effects' }
HyperGravityCell >> affect: aShip in: aBoard [

	aShip changeRequiredRollTo: requiredRoll
]

{ #category : 'as yet unclassified' }
HyperGravityCell >> initializeWithRequiredRoll: aNumber [

	requiredRoll := aNumber
]
