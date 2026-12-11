Class {
	#name : 'ReversePolarity',
	#superclass : 'Permanent',
	#instVars : [
		'reversedCell'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'removing' }
ReversePolarity >> removeEffectsWith: aCardEnforcer [

	reversedCell reversePolarity
]

{ #category : 'playing' }
ReversePolarity >> use: aCardEnforcer from: cardThrower target: aCellPosition [

	reversedCell := aCardEnforcer cellAt: aCellPosition.
	reversedCell reversePolarity.
	aCardEnforcer addActiveCardEffect: self
]
