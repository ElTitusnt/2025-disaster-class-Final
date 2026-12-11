Class {
	#name : 'ReversePolarity',
	#superclass : 'Permanent',
	#instVars : [
		'reversedCells'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'initialization' }
ReversePolarity >> initialize [

	super initialize.
	reversedCells := OrderedCollection new
]

{ #category : 'copying' }
ReversePolarity >> postCopy [

	super postCopy.
	reversedCells := reversedCells copy
]

{ #category : 'removing' }
ReversePolarity >> removeEffectsWith: aCardEnforcer [

	reversedCells removeLast reversePolarity
]

{ #category : 'playing' }
ReversePolarity >> use: aCardEnforcer from: cardThrower target: aCellPosition [

	| aCell |
	aCell := aCardEnforcer cellAt: aCellPosition.
	aCell reversePolarity.
	reversedCells addLast: aCell.
	aCardEnforcer addActiveCardEffect: self
]
