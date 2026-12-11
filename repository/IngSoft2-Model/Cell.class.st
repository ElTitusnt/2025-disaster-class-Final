Class {
	#name : 'Cell',
	#superclass : 'Object',
	#instVars : [
		'shipContainer',
		'target'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'effects' }
Cell >> affect: aShip in: aBoard [

	self subclassResponsibility
]

{ #category : 'effects' }
Cell >> affectAll: someShips in: aBoard [

	someShips do: [ :each | self affect: each in: aBoard ]
]

{ #category : 'effects' }
Cell >> applyEffectTo: aShip in: aBoard [

	target applyEffectOf: self triggeredBy: aShip in: aBoard
]

{ #category : 'polarity' }
Cell >> defaultTarget [

	^ LandingShipTarget new
]

{ #category : 'as yet unclassified' }
Cell >> enters: aShip [

	shipContainer add: aShip
]

{ #category : 'as yet unclassified' }
Cell >> entersAll: someShips [

	someShips do: [ :each | self enters: each ]
]

{ #category : 'as yet unclassified' }
Cell >> getShips [

	^ shipContainer
]

{ #category : 'testing' }
Cell >> includes: aShip [

	^ shipContainer includes: aShip
]

{ #category : 'testing' }
Cell >> includesAll: aCollectionOfShips [

	^ aCollectionOfShips allSatisfy: [ :ship |
		  shipContainer includes: ship ]
]

{ #category : 'initialization' }
Cell >> initialize [

	shipContainer := OrderedCollection new.
	target := self defaultTarget
]

{ #category : 'accessing' }
Cell >> leaves: aShip [

	shipContainer remove: aShip
]

{ #category : 'polarity' }
Cell >> reversePolarity [

	target := target reversed
]
