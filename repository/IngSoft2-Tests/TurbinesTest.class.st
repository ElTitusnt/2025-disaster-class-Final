Class {
	#name : 'TurbinesTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'running' }
TurbinesTest >> cellsWith: aCell at: aPosition [

	| someCells |
	someCells := (1 to: 20) collect: [ :index | RegularCell new ].
	someCells at: aPosition put: aCell.
	^ someCells
]

{ #category : 'running' }
TurbinesTest >> gameWithShips: someShipNames rolling: someRolls onCells: someCells withDeck: someCards [

	^ SpaceShipGame
		  withShipsNamed: someShipNames
		  playedWith: (OrderedCollection with: (CustomDie withRolls: someRolls))
		  createdWith: (FixedCellGenerator cells: someCells)
		  withWormholesAt: 19
		  and: 20
		  onABoardSized: 20
		  whichToParsecsIs: 20
		  forLaps: 3
		  withRewards: (FuelBuffReward by: 0)
		  andDeck: someCards
]

{ #category : 'running' }
TurbinesTest >> play: anAmountOfTurns turnsOf: aGame [

	anAmountOfTurns timesRepeat: [ aGame playTurn ]
]

{ #category : 'asserting' }
TurbinesTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
		self assert: error messageText equals: errorMessage ]
]

{ #category : 'tests' }
TurbinesTest >> test001ShipThatFallsIntoABlackHoleTwiceKeepsPlaying [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' )
				 rolling: #( 4 4 2 50 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 3 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 3.
	self deny: aGame isOver
]

{ #category : 'tests' }
TurbinesTest >> test002ShipThatFallsIntoABlackHoleThreeTimesIsLeftWithoutTurbinesAndStopsPlaying [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 8 1 4 1 4 1 1 1 50 )
				 onCells: (self cellsWith: BlackHoleCell new at: 9)
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 6 turnsOf: aGame.
	self assert: (aGame positions at: 'Apollo') equals: 5.
	self assert: (aGame positions at: 'Orion') equals: 4.

	self play: 2 turnsOf: aGame.
	self assert: (aGame positions at: 'Apollo') equals: 5.
	self assert: (aGame positions at: 'Orion') equals: 6.
	self deny: aGame isOver
]

{ #category : 'tests' }
TurbinesTest >> test003ShipLosesATurbineEachTimeItFailsToLeaveAHyperGravity [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 1 3 1 3 1 3 1 3 5 50 )
				 onCells:
				 (self
					  cellsWith: (HyperGravityCell requiringMinimumRoll: 6)
					  at: 2)
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 8 turnsOf: aGame.
	self assert: (aGame positions at: 'Apollo') equals: 2.
	self assert: (aGame positions at: 'Orion') equals: 13.

	aGame playTurn.
	self assert: (aGame positions at: 'Apollo') equals: 2.
	self assert: (aGame positions at: 'Orion') equals: 18
]

{ #category : 'tests' }
TurbinesTest >> test004ShipLosesATurbineEachTimeItRunsOutOfFuel [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' )
				 rolling: #( 6 )
				 onCells: (self cellsWith: RegularCell new at: 5)
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 12 turnsOf: aGame.
	self assert: (aGame positions at: 'Apollo') equals: 13.
	self deny: aGame isOver.

	aGame playTurn.
	self assert: (aGame positions at: 'Apollo') equals: 1.
	self assert: aGame isOver
]

{ #category : 'tests' }
TurbinesTest >> test005ShipWithoutTurbinesCannotPlayCards [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 8 1 4 1 4 1 1 1 50 )
				 onCells: (self cellsWith: BlackHoleCell new at: 9)
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 6 turnsOf: aGame.

	self
		should: [
			aGame
				playCard: (aGame deckOf: 'Apollo') first
				from: 'Apollo'
				to: 'Orion' ]
		raise: Error
		withMessageText: 'Apollo has no turbines left'
]

{ #category : 'tests' }
TurbinesTest >> test006GameIsOverWhenEveryShipIsLeftWithoutTurbines [

	| aGame someCells |
	someCells := self
					 cellsWith: (HyperGravityCell requiringMinimumRoll: 6)
					 at: 2.
	someCells at: 4 put: (HyperGravityCell requiringMinimumRoll: 6).
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 1 3 )
				 onCells: someCells
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 7 turnsOf: aGame.
	self deny: aGame isOver.

	aGame playTurn.
	self assert: aGame isOver.
	self
		should: [ aGame playTurn ]
		raise: Error
		withMessageText: 'game is over!'.
	self
		should: [ aGame skipTurn ]
		raise: Error
		withMessageText: 'game is over!'
]

{ #category : 'tests' }
TurbinesTest >> test007WhenEveryShipIsLeftWithoutTurbinesTheOneThatGotFurthestWins [

	| aGame someCells |
	someCells := self
					 cellsWith: (HyperGravityCell requiringMinimumRoll: 6)
					 at: 2.
	someCells at: 4 put: (HyperGravityCell requiringMinimumRoll: 6).
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 1 3 )
				 onCells: someCells
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 8 turnsOf: aGame.

	self assert: aGame winner name equals: 'Orion'.
	self
		assert: aGame rankings
		equals: #( 'Orion' 'Apollo' ) asOrderedCollection
]

{ #category : 'tests' }
TurbinesTest >> test008ThereIsNoWinnerWhileAShipCanStillPlay [

	| aGame someCells |
	someCells := self
					 cellsWith: (HyperGravityCell requiringMinimumRoll: 6)
					 at: 2.
	someCells at: 4 put: (HyperGravityCell requiringMinimumRoll: 6).
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 1 3 )
				 onCells: someCells
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 7 turnsOf: aGame.

	self
		should: [ aGame winner ]
		raise: Error
		withMessageText: 'There is no winner yet'
]

{ #category : 'tests' }
TurbinesTest >> test009ReversedBlackHoleTakesATurbineFromTheOtherShips [

	| aGame someCells |
	someCells := self cellsWith: BlackHoleCell new at: 5.
	someCells at: 9 put: BlackHoleCell new.
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 8 1 4 3 2 100 )
				 onCells: someCells
				 withDeck: {
						 ReversePolarity new.
						 Repeat new }.

	aGame playCard: (aGame deckOf: 'Apollo') first from: 'Apollo' to: 5.
	self play: 4 turnsOf: aGame.
	self assert: (aGame positions at: 'Apollo') equals: 1.
	self assert: (aGame positions at: 'Orion') equals: 5.

	aGame playTurn.
	self assert: (aGame positions at: 'Apollo') equals: 1.
	self assert: (aGame positions at: 'Orion') equals: 7.
	self
		should: [
			aGame
				playCard: (aGame deckOf: 'Apollo') first
				from: 'Apollo'
				to: 'Orion' ]
		raise: Error
		withMessageText: 'Apollo has no turbines left'
]

{ #category : 'tests' }
TurbinesTest >> test010TurbinesLostForDifferentReasonsAddUp [

	| aGame someCells |
	someCells := self cellsWith: BlackHoleCell new at: 9.
	someCells at: 6 put: (HyperGravityCell requiringMinimumRoll: 9).
	aGame := self
				 gameWithShips: #( 'Apollo' )
				 rolling: #( 8 1 1 9 )
				 onCells: someCells
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 3 turnsOf: aGame.
	self assert: (aGame positions at: 'Apollo') equals: 6.
	self deny: aGame isOver.

	aGame playTurn.
	self assert: (aGame positions at: 'Apollo') equals: 1.
	self assert: aGame isOver
]

{ #category : 'tests' }
TurbinesTest >> test011BlackHoleWithoutEnoughFuelToGoBackCostsTwoTurbines [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' )
				 rolling: #( 4 5 )
				 onCells: (self cellsWith: BlackHoleCell new at: 10)
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 5 turnsOf: aGame.
	self assert: (aGame positions at: 'Apollo') equals: 5.
	self deny: aGame isOver.

	aGame playTurn.
	self assert: (aGame positions at: 'Apollo') equals: 1.
	self assert: aGame isOver
]

{ #category : 'tests' }
TurbinesTest >> test012ShipWithoutTurbinesIsStillMovedByTheEffectsOfOtherShips [

	| aGame someCells |
	someCells := self cellsWith: BlackHoleCell new at: 9.
	someCells at: 12 put: AtomicBombCell new.
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 8 1 4 1 4 1 8 50 )
				 onCells: someCells
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 6 turnsOf: aGame.
	self assert: (aGame positions at: 'Apollo') equals: 5.
	self assert: (aGame positions at: 'Orion') equals: 4.

	aGame playTurn.
	self assert: (aGame positions at: 'Apollo') equals: 1.
	self assert: (aGame positions at: 'Orion') equals: 1
]

{ #category : 'tests' }
TurbinesTest >> test013ShipThatCompletesTheLapsWinsEvenIfAnotherShipWasLeftWithoutTurbines [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 1 10 1 10 1 10 1 10 10 10 200 )
				 onCells:
				 (self
					  cellsWith: (HyperGravityCell requiringMinimumRoll: 6)
					  at: 2)
				 withDeck: {
						 Repeat new.
						 Repeat new }.

	self play: 9 turnsOf: aGame.
	self deny: aGame isOver.

	aGame playTurn.
	self assert: aGame isOver.
	self assert: aGame winner name equals: 'Orion'.
	self
		assert: aGame rankings
		equals: #( 'Orion' 'Apollo' ) asOrderedCollection
]
