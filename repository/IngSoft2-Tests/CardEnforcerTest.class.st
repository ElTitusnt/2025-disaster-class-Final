Class {
	#name : 'CardEnforcerTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'running' }
CardEnforcerTest >> boardWith: someShips [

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

{ #category : 'as yet unclassified' }
CardEnforcerTest >> boardWithBlackHolesFor: someShips [

	| someCells |
	someCells := (1 to: 20) collect: [ :index | RegularCell new ].
	someCells at: 5 put: BlackHoleCell new.
	someCells at: 9 put: BlackHoleCell new.
	^ Board
		withShips: someShips
		boardSize: 20
		lengthInParsecs: 10
		lapsToWin: 1
		wormholeStart: 19
		wormholeEnd: 20
		cellGenerator: (FixedCellGenerator cells: someCells)
		cards: #(  )
]

{ #category : 'asserting' }
CardEnforcerTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
		self assert: error messageText equals: errorMessage ]
]

{ #category : 'tests' }
CardEnforcerTest >> test001ShipCannotPlayACardItDoesNotHold [

	| apollo orion someShips aCardEnforcer |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	someShips := OrderedCollection with: apollo with: orion.
	aCardEnforcer := CardEnforcer
						 withShips: someShips
						 withBoard: (self boardWith: someShips)
						 withTurnManager: (TurnManager withShips: someShips).

	self
		should: [
			aCardEnforcer
				playCard: Acceleration new
				from: apollo
				target: apollo ]
		raise: Error
		withMessageText: 'Apollo does not have a Acceleration card'
]

{ #category : 'tests' }
CardEnforcerTest >> test002PlayedCardLeavesTheHandOfTheShip [

	| apollo orion someShips aCardEnforcer aCard |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	someShips := OrderedCollection with: apollo with: orion.
	aCardEnforcer := CardEnforcer
						 withShips: someShips
						 withBoard: (self boardWith: someShips)
						 withTurnManager: (TurnManager withShips: someShips).
	aCard := Acceleration new.
	apollo giveCard: aCard.

	aCardEnforcer playCard: aCard from: apollo target: apollo.

	self assert: apollo cards isEmpty
]

{ #category : 'tests' }
CardEnforcerTest >> test003PermanentCardCannotBePlayedByAShipThatDoesNotHaveTheTurn [

	| apollo orion someShips aCardEnforcer aCard |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	someShips := OrderedCollection with: apollo with: orion.
	aCardEnforcer := CardEnforcer
						 withShips: someShips
						 withBoard: (self boardWith: someShips)
						 withTurnManager: (TurnManager withShips: someShips).
	aCard := Overload new.
	orion giveCard: aCard.

	self
		should: [ aCardEnforcer playCard: aCard from: orion target: 'Apollo' ]
		raise: Error
		withMessageText: 'You can only play this card when its your turn'.
	self assert: orion cards size equals: 1
]

{ #category : 'tests' }
CardEnforcerTest >> test004CardThatWasNotPlayedCannotBeCancelled [

	| apollo orion someShips aCardEnforcer aCard |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	someShips := OrderedCollection with: apollo with: orion.
	aCardEnforcer := CardEnforcer
						 withShips: someShips
						 withBoard: (self boardWith: someShips)
						 withTurnManager: (TurnManager withShips: someShips).
	aCard := Cancellation new.
	orion giveCard: aCard.

	self
		should: [
		aCardEnforcer playCard: aCard from: orion target: Overload new ]
		raise: Error
		withMessageText: 'There is no such active card'
]

{ #category : 'tests' }
CardEnforcerTest >> test005RedoCannotBePlayedWhenNoCardWasPlayedBefore [

	| apollo orion someShips aCardEnforcer aCard |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	someShips := OrderedCollection with: apollo with: orion.
	aCardEnforcer := CardEnforcer
						 withShips: someShips
						 withBoard: (self boardWith: someShips)
						 withTurnManager: (TurnManager withShips: someShips).
	aCard := Redo new.
	apollo giveCard: aCard.

	self
		should: [ aCardEnforcer playCard: aCard from: apollo target: 'Orion' ]
		raise: Error
		withMessageText: 'There is no card to redo'
]

{ #category : 'tests' }
CardEnforcerTest >> test006ShipWithoutTurbinesCannotPlayCards [

	| apollo orion someShips aCardEnforcer aCard |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	someShips := OrderedCollection with: apollo with: orion.
	aCardEnforcer := CardEnforcer
						 withShips: someShips
						 withBoard: (self boardWith: someShips)
						 withTurnManager: (TurnManager withShips: someShips).
	aCard := Cancellation new.
	orion giveCard: aCard.
	3 timesRepeat: [ orion loseTurbine ].

	self
		should: [
		aCardEnforcer playCard: aCard from: orion target: Overload new ]
		raise: Error
		withMessageText: 'Orion has no turbines left'
]

{ #category : 'tests' }
CardEnforcerTest >> test007CellsOutsideTheBoardCannotBeReached [

	| apollo orion someShips aCardEnforcer |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	someShips := OrderedCollection with: apollo with: orion.
	aCardEnforcer := CardEnforcer
						 withShips: someShips
						 withBoard: (self boardWith: someShips)
						 withTurnManager: (TurnManager withShips: someShips).

	self
		should: [ aCardEnforcer cellAt: 0 ]
		raise: Error
		withMessageText: 'There is no cell at that position'.
	self
		should: [ aCardEnforcer cellAt: 21 ]
		raise: Error
		withMessageText: 'There is no cell at that position'
]

{ #category : 'tests' }
CardEnforcerTest >> test008ShipCannotAllyWithItself [

	| apollo orion someShips aCardEnforcer aCard |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	someShips := OrderedCollection with: apollo with: orion.
	aCardEnforcer := CardEnforcer
		withShips: someShips
		withBoard: (self boardWith: someShips)
		withTurnManager: (TurnManager withShips: someShips).
	aCard := Ally new.
	apollo giveCard: aCard.

	self
		should: [ aCardEnforcer playCard: aCard from: apollo target: 'Apollo' ]
		raise: Error
		withMessageText: 'A ship cannot ally with itself'.
	self assert: apollo cards size equals: 1
]

{ #category : 'tests' }
CardEnforcerTest >> test009CancellingARedoneReversePolarityRestoresEachCellItReversed [

	| apollo orion someShips aBoard aCardEnforcer aReversePolarity aRedo aCancellation anotherCancellation |
	apollo := Ship withName: 'Apollo' and: 50.
	orion := Ship withName: 'Orion' and: 50.
	someShips := OrderedCollection with: apollo with: orion.
	aBoard := self boardWithBlackHolesFor: someShips.
	aCardEnforcer := CardEnforcer
		withShips: someShips
		withBoard: aBoard
		withTurnManager: (TurnManager withShips: someShips).
	aReversePolarity := ReversePolarity new.
	aRedo := Redo new.
	aCancellation := Cancellation new.
	anotherCancellation := Cancellation new.
	apollo
		giveCard: aReversePolarity;
		giveCard: aRedo;
		giveCard: aCancellation;
		giveCard: anotherCancellation.

	aCardEnforcer playCard: aReversePolarity from: apollo target: 5.
	aCardEnforcer playCard: aRedo from: apollo target: 9.
	aCardEnforcer playCard: aCancellation from: apollo target: aReversePolarity.
	aCardEnforcer playCard: anotherCancellation from: apollo target: aReversePolarity.

	aBoard moveShip: apollo by: 9.
	aBoard moveShip: orion by: 9.
	(aBoard cellAt: 5) applyEffectTo: apollo in: aBoard.
	self assert: (aBoard indexOfCellContaining: apollo) equals: 6.
	self assert: (aBoard indexOfCellContaining: orion) equals: 10.

	(aBoard cellAt: 9) applyEffectTo: orion in: aBoard.
	self assert: (aBoard indexOfCellContaining: apollo) equals: 6.
	self assert: (aBoard indexOfCellContaining: orion) equals: 6
]

{ #category : 'tests' }
CardEnforcerTest >> test010CopiesOfAReversePolarityDoNotShareTheCellsTheyReversed [

	| apollo orion someShips aBoard aCardEnforcer aReversePolarity anotherReversePolarity aCancellation |
	apollo := Ship withName: 'Apollo' and: 50.
	orion := Ship withName: 'Orion' and: 50.
	someShips := OrderedCollection with: apollo with: orion.
	aBoard := self boardWithBlackHolesFor: someShips.
	aCardEnforcer := CardEnforcer
		withShips: someShips
		withBoard: aBoard
		withTurnManager: (TurnManager withShips: someShips).
	aReversePolarity := ReversePolarity new.
	anotherReversePolarity := aReversePolarity copy.
	aCancellation := Cancellation new.
	apollo
		giveCard: aReversePolarity;
		giveCard: anotherReversePolarity;
		giveCard: aCancellation.

	aCardEnforcer playCard: aReversePolarity from: apollo target: 5.
	aCardEnforcer playCard: anotherReversePolarity from: apollo target: 9.
	aCardEnforcer playCard: aCancellation from: apollo target: aReversePolarity.

	aBoard moveShip: apollo by: 9.
	aBoard moveShip: orion by: 9.
	(aBoard cellAt: 5) applyEffectTo: apollo in: aBoard.
	self assert: (aBoard indexOfCellContaining: apollo) equals: 6.
	self assert: (aBoard indexOfCellContaining: orion) equals: 10
]
