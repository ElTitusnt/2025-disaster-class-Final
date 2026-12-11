Class {
	#name : 'TurnManagerTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
TurnManagerTest >> test001FirstShipHasTheFirstTurn [

	| apollo orion aTurnManager |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	aTurnManager := TurnManager withShips:
						(OrderedCollection with: apollo with: orion).

	self assert: aTurnManager currentTurnsShip equals: apollo
]

{ #category : 'tests' }
TurnManagerTest >> test002TurnGoesToTheNextShipAndThenBackToTheFirstOne [

	| apollo orion aTurnManager |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	aTurnManager := TurnManager withShips:
						(OrderedCollection with: apollo with: orion).

	aTurnManager advanceToNextPlayer.
	self assert: aTurnManager currentTurnsShip equals: orion.

	aTurnManager advanceToNextPlayer.
	self assert: aTurnManager currentTurnsShip equals: apollo
]

{ #category : 'tests' }
TurnManagerTest >> test003ShipWithoutTurbinesIsSkipped [

	| apollo orion vega aTurnManager |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	vega := Ship withName: 'Vega' and: 10.
	aTurnManager := TurnManager withShips:
						(OrderedCollection
							 with: apollo
							 with: orion
							 with: vega).
	3 timesRepeat: [ orion loseTurbine ].

	aTurnManager advanceToNextPlayer.
	self assert: aTurnManager currentTurnsShip equals: vega.

	aTurnManager advanceToNextPlayer.
	self assert: aTurnManager currentTurnsShip equals: apollo
]

{ #category : 'tests' }
TurnManagerTest >> test004OnlyShipLeftKeepsTheTurn [

	| apollo orion aTurnManager |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	aTurnManager := TurnManager withShips:
						(OrderedCollection with: apollo with: orion).
	3 timesRepeat: [ orion loseTurbine ].

	aTurnManager advanceToNextPlayer.

	self assert: aTurnManager currentTurnsShip equals: apollo.
	self assert: aTurnManager isAnyShipAbleToPlay
]

{ #category : 'tests' }
TurnManagerTest >> test005NoShipIsAbleToPlayWhenAllOfThemLostTheirTurbines [

	| apollo orion aTurnManager |
	apollo := Ship withName: 'Apollo' and: 10.
	orion := Ship withName: 'Orion' and: 10.
	aTurnManager := TurnManager withShips:
						(OrderedCollection with: apollo with: orion).
	3 timesRepeat: [
		apollo loseTurbine.
		orion loseTurbine ].

	aTurnManager advanceToNextPlayer.

	self deny: aTurnManager isAnyShipAbleToPlay
]
