Class {
	#name : 'BoardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
BoardTest >> test001ShipThatMovesSeveralLapsAtOnceCompletesAllOfThem [

	| aShip aBoard |
	aShip := Ship withName: 'Apollo' and: 10.
	aBoard := Board
		withShips: (OrderedCollection with: aShip)
		boardSize: 20
		lengthInParsecs: 10
		lapsToWin: 5
		wormholeStart: 19
		wormholeEnd: 20
		cellGenerator: (FixedCellGenerator withAllRegularCellAmount: 20)
		cards: #(  ).

	aBoard moveShip: aShip by: 45.

	self assert: (aBoard indexOfCellContaining: aShip) equals: 6.
	self assert: (aBoard lapsCompletedOf: aShip) equals: 2
]
