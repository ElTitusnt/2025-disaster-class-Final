Class {
	#name : 'RewardTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
RewardTest >> test001FuelBuffIncreasesTheFuelCapacityOfTheShip [

	| aShip |
	aShip := Ship withName: 'Apollo' and: 2.

	(FuelBuffReward by: 1) applyTo: aShip.
	aShip refuel.

	self assert: (aShip takeFuel: 3) equals: 3
]

{ #category : 'tests' }
RewardTest >> test002FuelBuffDoesNotRefuelTheShip [

	| aShip |
	aShip := Ship withName: 'Apollo' and: 2.

	(FuelBuffReward by: 1) applyTo: aShip.

	self assert: (aShip takeFuel: 3) equals: 0.
	self assert: (aShip takeFuel: 2) equals: 2
]

{ #category : 'tests' }
RewardTest >> test003FuelDebuffConsumesFuelOfTheShip [

	| aShip |
	aShip := Ship withName: 'Apollo' and: 2.

	(FuelDebuffReward by: 1) applyTo: aShip.

	self assert: (aShip takeFuel: 2) equals: 0.
	self assert: (aShip takeFuel: 1) equals: 1
]

{ #category : 'tests' }
RewardTest >> test004RewardManagerAppliesOneOfItsRewardsToTheShip [

	| aShip aRewardManager |
	aShip := Ship withName: 'Apollo' and: 2.
	aRewardManager := RewardManager with:
						  { ((FuelDebuffReward by: 1) -> 1) }.

	aRewardManager applyTo: aShip.

	self assert: (aShip takeFuel: 2) equals: 0.
	self assert: (aShip takeFuel: 1) equals: 1
]

{ #category : 'tests' }
RewardTest >> test005RewardManagerNeverAppliesARewardWithoutProbability [

	| aShip aRewardManager |
	aShip := Ship withName: 'Apollo' and: 2.
	aRewardManager := RewardManager with: {
							  ((FuelDebuffReward by: 1) -> 0).
							  ((FuelBuffReward by: 1) -> 1) }.

	10 timesRepeat: [ aRewardManager applyTo: aShip ].

	self assert: (aShip takeFuel: 2) equals: 2
]
