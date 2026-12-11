Class {
	#name : 'ShipTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'asserting' }
ShipTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
		self assert: error messageText equals: errorMessage ]
]

{ #category : 'tests' }
ShipTest >> test001ShipCannotBeCreatedWithoutFuel [

	self
		should: [ Ship withName: 'Apollo' and: 0 ]
		raise: Error
		withMessageText: 'A ship needs a positive amount of fuel'
]

{ #category : 'tests' }
ShipTest >> test002NewShipCanKeepPlaying [

	| aShip |
	aShip := Ship withName: 'Apollo' and: 10.

	self assert: aShip canKeepPlaying
]

{ #category : 'tests' }
ShipTest >> test003ShipThatLostTwoTurbinesCanKeepPlaying [

	| aShip |
	aShip := Ship withName: 'Apollo' and: 10.

	2 timesRepeat: [ aShip loseTurbine ].

	self assert: aShip canKeepPlaying
]

{ #category : 'tests' }
ShipTest >> test004ShipThatLostItsThreeTurbinesCannotKeepPlaying [

	| aShip |
	aShip := Ship withName: 'Apollo' and: 10.

	3 timesRepeat: [ aShip loseTurbine ].

	self deny: aShip canKeepPlaying.
	self
		should: [ aShip verifyCanKeepPlaying ]
		raise: Error
		withMessageText: 'Apollo has no turbines left'
]

{ #category : 'tests' }
ShipTest >> test005ShipGivesFuelOnlyWhenItHasEnough [

	| aShip |
	aShip := Ship withName: 'Apollo' and: 10.

	self assert: (aShip takeFuel: 11) equals: 0.
	self assert: (aShip takeFuel: 4) equals: 4.
	self assert: (aShip takeFuel: 7) equals: 0.
	self assert: (aShip takeFuel: 6) equals: 6
]

{ #category : 'tests' }
ShipTest >> test006ShipCannotUseACardItDoesNotHold [

	| aShip |
	aShip := Ship withName: 'Apollo' and: 10.

	self
		should: [ aShip useCard: Overload new ]
		raise: Error
		withMessageText: 'Apollo does not have a Overload card'
]

{ #category : 'tests' }
ShipTest >> test007UsedCardLeavesTheHandOfTheShip [

	| aShip aCard |
	aShip := Ship withName: 'Apollo' and: 10.
	aCard := Overload new.
	aShip giveCard: aCard.

	aShip useCard: aCard.

	self assert: aShip cards isEmpty
]

{ #category : 'tests' }
ShipTest >> test008HandOfTheShipCannotBeChangedFromOutside [

	| aShip |
	aShip := Ship withName: 'Apollo' and: 10.

	aShip cards add: Overload new.

	self assert: aShip cards isEmpty
]

{ #category : 'tests' }
ShipTest >> test009ShipLosesATurbineWithEachFuelPenalty [

	| aShip aBoard |
	aShip := Ship withName: 'Apollo' and: 10.
	aBoard := Board
				  withShips: (OrderedCollection with: aShip)
				  boardSize: 20
				  lengthInParsecs: 10
				  lapsToWin: 1
				  wormholeStart: 19
				  wormholeEnd: 20
				  cellGenerator: (FixedCellGenerator withAllRegularCellAmount: 20)
				  cards: #(  ).

	2 timesRepeat: [ aShip applyPenaltyIn: aBoard ].
	self assert: aShip canKeepPlaying.

	aShip applyPenaltyIn: aBoard.
	self deny: aShip canKeepPlaying
]
