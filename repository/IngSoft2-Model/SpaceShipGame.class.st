Class {
	#name : 'SpaceShipGame',
	#superclass : 'Object',
	#instVars : [
		'board',
		'dice',
		'ships',
		'cardEnforcer',
		'turnManager',
		'rewards'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
SpaceShipGame class >> validateShips: shipNames andDice: someDice [

	shipNames isEmpty ifTrue: [
		Error signal: 'Must have at least one ship' ].

	someDice isEmpty ifTrue: [
		Error signal: 'Dice collection cannot be empty' ]
]

{ #category : 'instance creation' }
SpaceShipGame class >> withShipsNamed: someShipNames playedWith: someDice createdWith: aCellGenerator withWormholesAt: aFirstWormholeLocation and: aSecondWormholeLocation onABoardSized: aBoardSize whichToParsecsIs: anAmountOfParsecs forLaps: aLapCount withRewards: someRewards andDeck: aDeckOfCards [

	self validateShips: someShipNames andDice: someDice.

	^ self new
		  initializeWith: someShipNames
		  withDice: someDice
		  withGenerator: aCellGenerator
		  withWormholesAt: aFirstWormholeLocation
		  and: aSecondWormholeLocation
		  withBoardSize: aBoardSize
		  withParsecs: anAmountOfParsecs
		  withLaps: aLapCount
		  withRewards: someRewards
		  andDeck: aDeckOfCards
]

{ #category : 'instance creation' }
SpaceShipGame class >> withShipsNamed: someShipNames playedWith: someDice onABoardSized: aBoardSize whichToParsecsIs: aLengthInParsecs forLaps: aLapCount withWormholesAt: aFirstWormholeLocation and: aSecondWormholeLocation [

	self validateShips: someShipNames andDice: someDice.

	^ self new
		  initializeWithShipNames: someShipNames
		  dice: someDice
		  boardSize: aBoardSize
		  lengthInParsecs: aLengthInParsecs
		  laps: aLapCount
		  wormholesAt: aFirstWormholeLocation
		  and: aSecondWormholeLocation
]

{ #category : 'private' }
SpaceShipGame >> createBoardSized: aBoardSize lengthInParsecs: aLengthInParsecs laps: aLapCount wormholesAt: aWormholeStartLocation and: aWormholeEndLocation generatedBy: aCellGenerator cards: someCards [

	board := Board
		withShips: ships
		boardSize: aBoardSize
		lengthInParsecs: aLengthInParsecs
		lapsToWin: aLapCount
		wormholeStart: aWormholeStartLocation
		wormholeEnd: aWormholeEndLocation
		cellGenerator: aCellGenerator
		cards: someCards.
	turnManager := TurnManager withShips: ships.
	cardEnforcer := CardEnforcer
		withShips: ships
		withBoard: board
		withTurnManager: turnManager
]

{ #category : 'private' }
SpaceShipGame >> createShipsNamed: someShipNames [

	ships := someShipNames collect: [ :eachName |
		Ship withName: eachName and: 2 * dice maxThrow ]
]

{ #category : 'accessing' }
SpaceShipGame >> currentTurnsShip [

	^ turnManager currentTurnsShip
]

{ #category : 'accessing' }
SpaceShipGame >> deckOf: aSpaceshipName [

	^ (self findShip: aSpaceshipName) cards
]

{ #category : 'private' }
SpaceShipGame >> defaultCellGeneratorFor: aBoardSize [

	| aDefaultDistribution |
	aDefaultDistribution := OrderedCollection new.
	aDefaultDistribution
		add: {
				0.3.
				[ RegularCell new ] };
		add: {
				0.1.
				[ CardCell new ] };
		add: {
				0.2.
				[ BlackHoleCell new ] };
		add: {
				0.2.
				[ HyperGravityCell requiringMinimumRoll: dice maxThrow atRandom ] };
		add: {
				0.1.
				[ MoonWalkCell withSteps: 3 ] };
		add: {
				0.08.
				[
				HyperJumpCell withLengths: {
							2 parsecs.
							5 lightYears.
							7 parsecs } asOrderedCollection ] };
		add: {
				0.02.
				[ AtomicBombCell new ] }.

	^ CellGenerator
		  withCellCount: aBoardSize
		  andDistribution: aDefaultDistribution
]

{ #category : 'private' }
SpaceShipGame >> defaultDeck [

	^ {
		  Cancellation new.
		  Repeat new.
		  Acceleration new.
		  Ally new.
		  Overload new.
		  Redo new.
		  ReversePolarity new }
]

{ #category : 'private' }
SpaceShipGame >> defaultRewards [

	^ RewardManager with: {
			  ((FuelBuffReward by: 1) -> 0.2).
			  ((FuelDebuffReward by: 1) -> 0.8) }
]

{ #category : 'accessing' }
SpaceShipGame >> findShip: aShipName [

	^ ships
		  detect: [ :ship | ship name = aShipName ]
		  ifNone: [ Error signal: 'No ship name found' ]
]

{ #category : 'initialization' }
SpaceShipGame >> initializeWith: someShipNames withDice: someDice withGenerator: aCellGenerator withWormholesAt: aWormholeStartLocation and: aWormholeEndLocation withBoardSize: aBoardSize withParsecs: aLengthInParsecs withLaps: aLapCount withRewards: someRewards andDeck: aDeckOfCards [

	dice := Dice with: someDice.
	rewards := someRewards.
	self createShipsNamed: someShipNames.
	ships do: [ :ship |
		ship
			giveCard: aDeckOfCards first deepCopy;
			giveCard: aDeckOfCards second deepCopy ].
	self
		createBoardSized: aBoardSize
		lengthInParsecs: aLengthInParsecs
		laps: aLapCount
		wormholesAt: aWormholeStartLocation
		and: aWormholeEndLocation
		generatedBy: aCellGenerator
		cards: aDeckOfCards
]

{ #category : 'initialization' }
SpaceShipGame >> initializeWithShipNames: someShipNames dice: someDice boardSize: aBoardSize lengthInParsecs: aLengthInParsecs laps: aLapCount wormholesAt: aWormholeStartLocation and: aWormholeEndLocation [

	| availableCards |
	dice := Dice with: someDice.
	rewards := self defaultRewards.
	availableCards := self defaultDeck.
	self createShipsNamed: someShipNames.
	ships do: [ :ship |
		ship
			giveCard: availableCards atRandom copy;
			giveCard: availableCards atRandom copy ].
	self
		createBoardSized: aBoardSize
		lengthInParsecs: aLengthInParsecs
		laps: aLapCount
		wormholesAt: aWormholeStartLocation
		and: aWormholeEndLocation
		generatedBy: (self defaultCellGeneratorFor: aBoardSize)
		cards: availableCards
]

{ #category : 'testing' }
SpaceShipGame >> isOver [

	^ board anyShipCompletedAllLaps or: [
		  turnManager isAnyShipAbleToPlay not ]
]

{ #category : 'private' }
SpaceShipGame >> leaderOfTheStrandedRace [

	turnManager isAnyShipAbleToPlay ifTrue: [
		Error signal: 'There is no winner yet' ].
	^ self findShip: self rankings first
]

{ #category : 'playing' }
SpaceShipGame >> playCard: aCard from: aShipNamed to: aTargetNamed [

	| aShip |
	self verifyIsNotOver.
	aShip := self findShip: aShipNamed.
	cardEnforcer playCard: aCard from: aShip target: aTargetNamed
]

{ #category : 'playing' }
SpaceShipGame >> playTurn [

	| spaceshipToPlay diceThrow |
	self verifyIsNotOver.
	spaceshipToPlay := turnManager currentTurnsShip.
	diceThrow := dice throw.
	diceThrow = dice maxThrow ifTrue: [ rewards applyTo: spaceshipToPlay ].
	spaceshipToPlay playTurnIn: board withDiceResult: diceThrow.
	turnManager advanceToNextPlayer
]

{ #category : 'accessing' }
SpaceShipGame >> positionOfShip: aShip [

	^ board indexOfCellContaining: aShip
]

{ #category : 'accessing' }
SpaceShipGame >> positions [

	^ Dictionary newFrom:
		  (ships collect: [ :ship |
			   ship name -> (self positionOfShip: ship) ])
]

{ #category : 'accessing' }
SpaceShipGame >> rankings [

	self isOver ifFalse: [ Error signal: 'Game is not over' ].
	^ (RankingTable forPlayers: ships withGameboard: board) rankings
]

{ #category : 'accessing' }
SpaceShipGame >> ships [

	^ ships
]

{ #category : 'playing' }
SpaceShipGame >> skipTurn [

	self verifyIsNotOver.
	self currentTurnsShip refuel.
	turnManager advanceToNextPlayer
]

{ #category : 'private' }
SpaceShipGame >> verifyIsNotOver [

	self isOver ifTrue: [ Error signal: 'game is over!' ]
]

{ #category : 'accessing' }
SpaceShipGame >> winner [

	^ board shipThatCompletedAllLapsIfNone: [ self leaderOfTheStrandedRace ]
]
