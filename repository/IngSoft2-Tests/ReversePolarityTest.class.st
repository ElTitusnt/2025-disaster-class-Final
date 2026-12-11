Class {
	#name : 'ReversePolarityTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'running' }
ReversePolarityTest >> cellsWith: aCell at: aPosition [

	| someCells |
	someCells := (1 to: 20) collect: [ :index | RegularCell new ].
	someCells at: aPosition put: aCell.
	^ someCells
]

{ #category : 'running' }
ReversePolarityTest >> gameWithShips: someShipNames rolling: someRolls onCells: someCells withDeck: someCards [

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
ReversePolarityTest >> play: anAmountOfTurns turnsOf: aGame [

	anAmountOfTurns timesRepeat: [ aGame playTurn ]
]

{ #category : 'running' }
ReversePolarityTest >> reversePolarityOf: aShipName in: aGame [

	^ (aGame deckOf: aShipName) first
]

{ #category : 'asserting' }
ReversePolarityTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
		self assert: error messageText equals: errorMessage ]
]

{ #category : 'tests' }
ReversePolarityTest >> test001ReversedBlackHoleAffectsEveryShipButTheOneThatLanded [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' 'Vega' )
				 rolling: #( 6 6 4 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 5.
	self play: 3 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 3.
	self assert: (aGame positions at: 'Orion') equals: 3.
	self assert: (aGame positions at: 'Vega') equals: 5
]

{ #category : 'tests' }
ReversePolarityTest >> test002BlackHoleKeepsItsUsualEffectWhenItIsNotReversed [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 6 4 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	self play: 2 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 7.
	self assert: (aGame positions at: 'Orion') equals: 1
]

{ #category : 'tests' }
ReversePolarityTest >> test003ReversePolarityOnlyAffectsTheTargetedCellAndNotEveryCellOfItsKind [

	| aGame someCells |
	someCells := self cellsWith: BlackHoleCell new at: 5.
	someCells at: 9 put: BlackHoleCell new.
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 8 2 100 )
				 onCells: someCells
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 5.
	self play: 2 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 5.
	self assert: (aGame positions at: 'Orion') equals: 3
]

{ #category : 'tests' }
ReversePolarityTest >> test004ReversedWormholeMovesEveryShipButTheOneThatLandedToTheExit [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' 'Vega' )
				 rolling: #( 5 5 18 100 )
				 onCells: (self cellsWith: RegularCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 19.
	self play: 3 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 20.
	self assert: (aGame positions at: 'Orion') equals: 20.
	self assert: (aGame positions at: 'Vega') equals: 19
]

{ #category : 'tests' }
ReversePolarityTest >> test005ReversedAtomicBombAffectsNoShip [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 6 4 100 )
				 onCells: (self cellsWith: AtomicBombCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 5.
	self play: 2 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 7.
	self assert: (aGame positions at: 'Orion') equals: 5
]

{ #category : 'tests' }
ReversePolarityTest >> test006ReversedMoonWalkOnlyAffectsTheShipThatLanded [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 6 4 100 )
				 onCells: (self cellsWith: (MoonWalkCell withSteps: 3) at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 5.
	self play: 2 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 7.
	self assert: (aGame positions at: 'Orion') equals: 2
]

{ #category : 'tests' }
ReversePolarityTest >> test007ReversedHyperGravityHoldsEveryShipButTheOneThatLanded [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 6 4 2 3 100 )
				 onCells:
				 (self
					  cellsWith: (HyperGravityCell requiringMinimumRoll: 5)
					  at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 5.
	self play: 4 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 7.
	self assert: (aGame positions at: 'Orion') equals: 8
]

{ #category : 'tests' }
ReversePolarityTest >> test008ReversedHyperJumpMovesEveryOtherShipTheSameLength [

	| aGame aHyperJump |
	aHyperJump := HyperJumpCell withLengths: {
						  2 parsecs.
						  4 parsecs }.
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' 'Vega' )
				 rolling: #( 6 7 4 100 )
				 onCells: (self cellsWith: aHyperJump at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 5.
	self play: 3 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 9.
	self assert: (aGame positions at: 'Orion') equals: 10.
	self assert: (aGame positions at: 'Vega') equals: 5
]

{ #category : 'tests' }
ReversePolarityTest >> test009ReversedCardCellGivesACardToEveryShipButTheOneThatLanded [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 6 4 100 )
				 onCells: (self cellsWith: CardCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame playTurn.
	aGame
		playCard: (self reversePolarityOf: 'Orion' in: aGame)
		from: 'Orion'
		to: 5.
	aGame playTurn.

	self assert: (aGame deckOf: 'Apollo') size equals: 3.
	self assert: (aGame deckOf: 'Orion') size equals: 1
]

{ #category : 'tests' }
ReversePolarityTest >> test010ReversedRegularCellStillHasNoEffect [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 6 4 100 )
				 onCells: (self cellsWith: RegularCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 5.
	self play: 2 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 7.
	self assert: (aGame positions at: 'Orion') equals: 5
]

{ #category : 'tests' }
ReversePolarityTest >> test011TwoReversePolaritiesOnTheSameCellRestoreItsOriginalEffect [

	| aGame someCards |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 4 2 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 ReversePolarity new }.
	someCards := aGame deckOf: 'Apollo'.

	aGame playCard: someCards first from: 'Apollo' to: 5.
	aGame playCard: someCards second from: 'Apollo' to: 5.
	self play: 2 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 1.
	self assert: (aGame positions at: 'Orion') equals: 3
]

{ #category : 'tests' }
ReversePolarityTest >> test012CancellingAReversePolarityRestoresTheOriginalEffectOfTheCell [

	| aGame someCards |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 4 2 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.
	someCards := aGame deckOf: 'Apollo'.

	aGame playCard: someCards first from: 'Apollo' to: 5.
	aGame playCard: someCards second from: 'Apollo' to: someCards first.
	self play: 2 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 1.
	self assert: (aGame positions at: 'Orion') equals: 3
]

{ #category : 'tests' }
ReversePolarityTest >> test013RedoingAReversePolarityOnTheSameCellReversesItAgain [

	| aGame someCards |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 4 2 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Redo new }.
	someCards := aGame deckOf: 'Apollo'.

	aGame playCard: someCards first from: 'Apollo' to: 5.
	aGame playCard: someCards second from: 'Apollo' to: 5.
	self play: 2 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 1.
	self assert: (aGame positions at: 'Orion') equals: 3
]

{ #category : 'tests' }
ReversePolarityTest >> test014ReversePolarityCannotTargetACellOutsideTheBoard [

	| aGame aReversePolarity |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 4 2 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.
	aReversePolarity := self reversePolarityOf: 'Apollo' in: aGame.

	self
		should: [ aGame playCard: aReversePolarity from: 'Apollo' to: 21 ]
		raise: Error
		withMessageText: 'There is no cell at that position'.
	self assert: (aGame deckOf: 'Apollo') size equals: 2
]

{ #category : 'tests' }
ReversePolarityTest >> test015ReversePolarityCannotTargetSomethingThatIsNotACell [

	| aGame aReversePolarity |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 4 2 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.
	aReversePolarity := self reversePolarityOf: 'Apollo' in: aGame.

	self
		should: [
		aGame playCard: aReversePolarity from: 'Apollo' to: 'Orion' ]
		raise: Error
		withMessageText: 'There is no cell at that position'
]

{ #category : 'tests' }
ReversePolarityTest >> test016ReversePolarityCanOnlyBePlayedByTheShipThatHasTheTurn [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 4 2 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	self
		should: [
			aGame
				playCard: (self reversePolarityOf: 'Orion' in: aGame)
				from: 'Orion'
				to: 5 ]
		raise: Error
		withMessageText: 'You can only play this card when its your turn'
]

{ #category : 'tests' }
ReversePolarityTest >> test017RepeatOnAReversedCellAppliesItsEffectToEveryShipButTheTargetedOne [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 6 4 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Repeat new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 5.
	self play: 2 turnsOf: aGame.
	aGame
		playCard: (aGame deckOf: 'Orion') second
		from: 'Orion'
		to: 'Apollo'.

	self assert: (aGame positions at: 'Apollo') equals: 3.
	self assert: (aGame positions at: 'Orion') equals: 1
]

{ #category : 'tests' }
ReversePolarityTest >> test018ReversedCellStaysReversedForEveryShipThatLandsOnIt [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 6 4 2 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 5.
	self play: 2 turnsOf: aGame.
	self assert: (aGame positions at: 'Apollo') equals: 3.
	self assert: (aGame positions at: 'Orion') equals: 5.

	aGame playTurn.
	self assert: (aGame positions at: 'Apollo') equals: 5.
	self assert: (aGame positions at: 'Orion') equals: 1
]

{ #category : 'tests' }
ReversePolarityTest >> test019ReversingOneEndOfAWormholeDoesNotReverseTheOtherEnd [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 6 19 100 )
				 onCells: (self cellsWith: RegularCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	aGame
		playCard: (self reversePolarityOf: 'Apollo' in: aGame)
		from: 'Apollo'
		to: 19.
	self play: 2 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 7.
	self assert: (aGame positions at: 'Orion') equals: 19
]

{ #category : 'tests' }
ReversePolarityTest >> test020CancellingOneOfTwoReversePolaritiesLeavesTheCellReversed [

	| aGame someCards |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 6 4 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.
	someCards := aGame deckOf: 'Apollo'.

	aGame playCard: someCards first from: 'Apollo' to: 5.
	aGame playTurn.
	aGame
		playCard: (self reversePolarityOf: 'Orion' in: aGame)
		from: 'Orion'
		to: 5.
	aGame playCard: someCards second from: 'Apollo' to: someCards first.
	aGame playTurn.

	self assert: (aGame positions at: 'Apollo') equals: 3.
	self assert: (aGame positions at: 'Orion') equals: 5
]

{ #category : 'tests' }
ReversePolarityTest >> test021ShipThatLandsOnAReversedBlackHoleDoesNotLoseATurbine [

	| aGame someCells someCards |
	someCells := self cellsWith: BlackHoleCell new at: 5.
	someCells at: 9 put: BlackHoleCell new.
	someCells at: 13 put: BlackHoleCell new.
	aGame := self
				 gameWithShips: #( 'Apollo' )
				 rolling: #( 4 4 4 2 100 )
				 onCells: someCells
				 withDeck: {
						 ReversePolarity new.
						 ReversePolarity new }.
	someCards := aGame deckOf: 'Apollo'.

	aGame playCard: someCards first from: 'Apollo' to: 5.
	aGame playCard: someCards second from: 'Apollo' to: 9.
	self play: 4 turnsOf: aGame.

	self assert: (aGame positions at: 'Apollo') equals: 11.
	self deny: aGame isOver
]

{ #category : 'tests' }
ReversePolarityTest >> test022ReversePolarityCannotTargetPositionZeroOrANegativeOne [

	| aGame aReversePolarity |
	aGame := self
				 gameWithShips: #( 'Apollo' 'Orion' )
				 rolling: #( 4 2 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.
	aReversePolarity := self reversePolarityOf: 'Apollo' in: aGame.

	self
		should: [ aGame playCard: aReversePolarity from: 'Apollo' to: 0 ]
		raise: Error
		withMessageText: 'There is no cell at that position'.
	self
		should: [ aGame playCard: aReversePolarity from: 'Apollo' to: -3 ]
		raise: Error
		withMessageText: 'There is no cell at that position'
]

{ #category : 'tests' }
ReversePolarityTest >> test023ReversePolarityCannotBePlayedOnceTheGameIsOver [

	| aGame |
	aGame := self
				 gameWithShips: #( 'Apollo' )
				 rolling: #( 20 20 20 100 )
				 onCells: (self cellsWith: BlackHoleCell new at: 5)
				 withDeck: {
						 ReversePolarity new.
						 Cancellation new }.

	self play: 3 turnsOf: aGame.

	self assert: aGame isOver.
	self
		should: [
			aGame
				playCard: (self reversePolarityOf: 'Apollo' in: aGame)
				from: 'Apollo'
				to: 5 ]
		raise: Error
		withMessageText: 'game is over!'
]
