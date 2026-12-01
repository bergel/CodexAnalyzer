Class {
	#name : 'CAAbstractEvent',
	#superclass : 'Object',
	#instVars : [
		'timestamp',
		'ordinal',
		'payload'
	],
	#category : 'CodexAnalyzer',
	#package : 'CodexAnalyzer'
}

{ #category : 'accessing' }
CAAbstractEvent class >> classForType: aTypeAsString [
	^ self allSubclasses detect: [ :each | each typeValue = aTypeAsString ]
]

{ #category : 'accessing' }
CAAbstractEvent >> ordinal [

	^ ordinal
]

{ #category : 'accessing' }
CAAbstractEvent >> ordinal: aNumber [

	ordinal := aNumber
]

{ #category : 'accessing' }
CAAbstractEvent >> payload [

	^ payload
]

{ #category : 'accessing' }
CAAbstractEvent >> payload: anObject [

	payload := anObject
]

{ #category : 'accessing' }
CAAbstractEvent >> timestamp [

	^ timestamp
]

{ #category : 'accessing' }
CAAbstractEvent >> timestamp: anObject [

	timestamp := anObject
]
