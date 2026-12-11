Class {
	#name : 'MoonWalkCell',
	#superclass : 'Cell',
	#instVars : [
		'stepsBack'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
MoonWalkCell class >> withSteps: n [

	^ self new initializeWithSteps: n
]

{ #category : 'effects' }
MoonWalkCell >> affect: aShip in: aBoard [

	aShip move: stepsBack negated in: aBoard
]

{ #category : 'polarity' }
MoonWalkCell >> defaultTarget [

	^ OtherShipsTarget new
]

{ #category : 'as yet unclassified' }
MoonWalkCell >> initializeWithSteps: n [

	stepsBack := n
]
