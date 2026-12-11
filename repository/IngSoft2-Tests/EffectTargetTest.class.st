Class {
	#name : 'EffectTargetTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'running' }
EffectTargetTest >> boardWith: someShips [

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
EffectTargetTest >> test001EachTargetKnowsWhichOneIsItsOpposite [

	self
		assert: LandingShipTarget new reversed class
		equals: OtherShipsTarget.
	self
		assert: OtherShipsTarget new reversed class
		equals: LandingShipTarget.
	self assert: AllShipsTarget new reversed class equals: NoShipTarget.
	self assert: NoShipTarget new reversed class equals: AllShipsTarget
]

{ #category : 'tests' }
EffectTargetTest >> test002CellThatTargetsTheLandingShipOnlyAffectsThatShip [

	| apollo orion aBoard aBlackHole |
	apollo := Ship withName: 'Apollo' and: 50.
	orion := Ship withName: 'Orion' and: 50.
	aBoard := self boardWith: (OrderedCollection with: apollo with: orion).
	aBoard moveShip: apollo by: 9.
	aBoard moveShip: orion by: 9.
	aBlackHole := BlackHoleCell new.

	aBlackHole applyEffectTo: apollo in: aBoard.

	self assert: (aBoard indexOfCellContaining: apollo) equals: 6.
	self assert: (aBoard indexOfCellContaining: orion) equals: 10
]

{ #category : 'tests' }
EffectTargetTest >> test003ReversingACellThatTargetsTheLandingShipMakesItAffectTheOtherShips [

	| apollo orion aBoard aBlackHole |
	apollo := Ship withName: 'Apollo' and: 50.
	orion := Ship withName: 'Orion' and: 50.
	aBoard := self boardWith: (OrderedCollection with: apollo with: orion).
	aBoard moveShip: apollo by: 9.
	aBoard moveShip: orion by: 9.
	aBlackHole := BlackHoleCell new.

	aBlackHole reversePolarity.
	aBlackHole applyEffectTo: apollo in: aBoard.

	self assert: (aBoard indexOfCellContaining: apollo) equals: 10.
	self assert: (aBoard indexOfCellContaining: orion) equals: 6
]

{ #category : 'tests' }
EffectTargetTest >> test004ReversingACellThatTargetsTheOtherShipsMakesItAffectTheLandingShip [

	| apollo orion aBoard aMoonWalk |
	apollo := Ship withName: 'Apollo' and: 50.
	orion := Ship withName: 'Orion' and: 50.
	aBoard := self boardWith: (OrderedCollection with: apollo with: orion).
	aBoard moveShip: apollo by: 9.
	aBoard moveShip: orion by: 9.
	aMoonWalk := MoonWalkCell withSteps: 2.

	aMoonWalk applyEffectTo: apollo in: aBoard.
	self assert: (aBoard indexOfCellContaining: apollo) equals: 10.
	self assert: (aBoard indexOfCellContaining: orion) equals: 8.

	aMoonWalk reversePolarity.
	aMoonWalk applyEffectTo: apollo in: aBoard.
	self assert: (aBoard indexOfCellContaining: apollo) equals: 8.
	self assert: (aBoard indexOfCellContaining: orion) equals: 8
]

{ #category : 'tests' }
EffectTargetTest >> test005ReversingACellThatTargetsEveryShipMakesItAffectNoShip [

	| apollo orion aBoard anAtomicBomb |
	apollo := Ship withName: 'Apollo' and: 50.
	orion := Ship withName: 'Orion' and: 50.
	aBoard := self boardWith: (OrderedCollection with: apollo with: orion).
	aBoard moveShip: apollo by: 9.
	aBoard moveShip: orion by: 5.
	anAtomicBomb := AtomicBombCell new.

	anAtomicBomb reversePolarity.
	anAtomicBomb applyEffectTo: apollo in: aBoard.
	self assert: (aBoard indexOfCellContaining: apollo) equals: 10.
	self assert: (aBoard indexOfCellContaining: orion) equals: 6.

	anAtomicBomb reversePolarity.
	anAtomicBomb applyEffectTo: apollo in: aBoard.
	self assert: (aBoard indexOfCellContaining: apollo) equals: 1.
	self assert: (aBoard indexOfCellContaining: orion) equals: 1
]
