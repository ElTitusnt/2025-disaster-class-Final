Class {
	#name : 'HyperJumpCell',
	#superclass : 'Cell',
	#instVars : [
		'lengths'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
HyperJumpCell class >> withLengths: aCollectionOfLenghts [

	^ self new initializeWith: aCollectionOfLenghts
]

{ #category : 'effects' }
HyperJumpCell >> affect: aShip in: aBoard [

	self affectAll: (OrderedCollection with: aShip) in: aBoard
]

{ #category : 'effects' }
HyperJumpCell >> affectAll: someShips in: aBoard [

	| aLength |
	aLength := self nextLength.
	someShips do: [ :each |
		each move: (aLength toCellsOf: aBoard) in: aBoard ]
]

{ #category : 'initialization' }
HyperJumpCell >> initializeWith: someLengths [

	lengths := someLengths asOrderedCollection.
	^ self
]

{ #category : 'private' }
HyperJumpCell >> nextLength [

	| aLength |
	aLength := lengths removeFirst.
	lengths addLast: aLength.
	^ aLength
]
