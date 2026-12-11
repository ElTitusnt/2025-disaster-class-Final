"
I am the state of a Cell that decides which ships receive its effect when a ship lands on it.
Each one of my subclasses knows which target is its opposite, so a cell can reverse its polarity without knowing which target it has.
"
Class {
	#name : 'EffectTarget',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'applying' }
EffectTarget >> applyEffectOf: aCell triggeredBy: aShip in: aBoard [

	aCell affectAll: (self shipsReachedWhen: aShip landsOn: aBoard) in: aBoard
]

{ #category : 'polarity' }
EffectTarget >> reversed [

	self subclassResponsibility
]

{ #category : 'private' }
EffectTarget >> shipsReachedWhen: aShip landsOn: aBoard [

	self subclassResponsibility
]
