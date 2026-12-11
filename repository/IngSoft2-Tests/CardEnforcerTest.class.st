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
