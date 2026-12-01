Class {
	#name : 'CodexAnalyzer',
	#superclass : 'Object',
	#instVars : [
		'events'
	],
	#category : 'CodexAnalyzer',
	#package : 'CodexAnalyzer'
}

{ #category : 'accessing' }
CodexAnalyzer >> events [
	^ events
]

{ #category : 'public' }
CodexAnalyzer >> importJSONText: aString [
	| jsons cls |
	jsons := aString lines collect: [ :js | STONJSON fromString: js ].
	events := jsons collect: [ :j |
		cls := CAAbstractEvent classForType: (j at: 'type').
		cls new
			ordinal: (j at: 'ordinal') asInteger;
			timestamp: (DateAndTime fromString: (j at: 'timestamp'));
			payload: (j at: 'payload');
			yourself ].
	
]

{ #category : 'initialization' }
CodexAnalyzer >> initialize [
	super initialize.
	events := OrderedCollection new
]

{ #category : 'accessing' }
CodexAnalyzer >> numberOfEvents [
	^ events size
]
