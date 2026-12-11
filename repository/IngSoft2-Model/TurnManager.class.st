Class {
	#name : 'TurnManager',
	#superclass : 'Object',
	#instVars : [
		'ships',
		'shipTurnIndex'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'as yet unclassified' }
TurnManager class >> withShips: someShips [

	^ self new initializeWithShips: someShips
]

{ #category : 'initialization' }
TurnManager >> advanceToNextPlayer [

	| upcomingTurns |
	upcomingTurns := (1 to: ships size) collect: [ :offset |
		shipTurnIndex + offset - 1 \\ ships size + 1 ].
	shipTurnIndex := upcomingTurns
		detect: [ :index | (ships at: index) canKeepPlaying ]
		ifNone: [ shipTurnIndex ]
]

{ #category : 'initialization' }
TurnManager >> currentTurnsShip [

	^ ships at: shipTurnIndex
]

{ #category : 'initialization' }
TurnManager >> initializeWithShips: someShips [

	ships := someShips.
	shipTurnIndex := 1.
	^ self
]

{ #category : 'testing' }
TurnManager >> isAnyShipAbleToPlay [

	^ ships anySatisfy: [ :ship | ship canKeepPlaying ]
]
