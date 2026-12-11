Class {
	#name : 'LengthUnitsTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'running' }
LengthUnitsTest >> boardWith: someShips [

	^ Board
		  withShips: someShips
		  boardSize: 20
		  lengthInParsecs: 10
		  lapsToWin: 1
		  wormholeStart: 19
		  wormholeEnd: 20
		  cellGenerator: (FixedCellGenerator withAllRegularCellAmount: 20)
		  cards: #(  )
]

{ #category : 'tests' }
LengthUnitsTest >> test001ParsecsAreConvertedToCellsOfTheBoard [

	| aBoard |
	aBoard := self boardWith:
				  (OrderedCollection with: (Ship withName: 'Apollo' and: 10)).

	self assert: (3 parsecs toCellsOf: aBoard) equals: 6
]

{ #category : 'tests' }
LengthUnitsTest >> test002LightYearsAreConvertedToCellsOfTheBoard [

	| aBoard |
	aBoard := self boardWith:
				  (OrderedCollection with: (Ship withName: 'Apollo' and: 10)).

	self assert: (6 lightYears toCellsOf: aBoard) equals: 4
]

{ #category : 'tests' }
LengthUnitsTest >> test003LightYearsThatDoNotCompleteAParsecAreIgnored [

	| aBoard |
	aBoard := self boardWith:
				  (OrderedCollection with: (Ship withName: 'Apollo' and: 10)).

	self assert: (5 lightYears toCellsOf: aBoard) equals: 2.
	self assert: (2 lightYears toCellsOf: aBoard) equals: 0
]

{ #category : 'tests' }
LengthUnitsTest >> test004APlainNumberIsAlreadyAnAmountOfCells [

	| aBoard |
	aBoard := self boardWith:
				  (OrderedCollection with: (Ship withName: 'Apollo' and: 10)).

	self assert: (7 toCellsOf: aBoard) equals: 7
]
