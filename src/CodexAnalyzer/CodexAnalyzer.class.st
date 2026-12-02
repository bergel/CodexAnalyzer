Class {
	#name : 'CodexAnalyzer',
	#superclass : 'Object',
	#instVars : [
		'events'
	],
	#category : 'CodexAnalyzer',
	#package : 'CodexAnalyzer'
}

{ #category : 'examples' }
CodexAnalyzer class >> example01 [
	| c ca |
	ca := CodexAnalyzer new .
	c := ca
		importJSONText: (CodexAnalyzerData new data1);
		visualizeTimeLine.
	"c inspect"
	
	^ ca
]

{ #category : 'accessing - computed' }
CodexAnalyzer >> allEventMsgs [
	^ events select: [ :e | e class == CAEventMsg ] 
]

{ #category : 'accessing - computed' }
CodexAnalyzer >> allResponseItems [
	^ events select: [ :e | e class == CAResponseItem ] 
]

{ #category : 'accessing - computed' }
CodexAnalyzer >> allSessionMetas [
	^ events select: [ :e | e class == CASessionMeta ] 
]

{ #category : 'accessing - computed' }
CodexAnalyzer >> allTokenUsageRecords [
	^ events select: [ :e | e class == CATokenUsageRecord ] 
]

{ #category : 'accessing - computed' }
CodexAnalyzer >> allTurnContexts [
	^ events select: [ :e | e class == CATurnContext ] 
]

{ #category : 'accessing - computed' }
CodexAnalyzer >> allWorldStates [
	^ events select: [ :e | e class == CAWorldState ] 
]

{ #category : 'accessing' }
CodexAnalyzer >> events [
	^ events
]

{ #category : 'accessing' }
CodexAnalyzer >> getAll: aClass [
	^ events select: [ :e | e class == aClass ] 
]

{ #category : 'public' }
CodexAnalyzer >> importJSONText: aString [
	"
	self new importJSONText: (CodexAnalyzerData new data1); yourself
	"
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

{ #category : 'public - visualization' }
CodexAnalyzer >> inspectorCanvas: aBuilder [
	<inspectorPresentationOrder: 90 title: 'Canvas'>
	
	^ (aBuilder instantiate: SpRoassalInspectorPresenter)
		canvas: self visualizeTimeLine;
		yourself
]

{ #category : 'public - visualization' }
CodexAnalyzer >> inspectorTimeLine: aBuilder [
	<inspectorPresentationOrder: 90 title: 'TimeLine'>
	
	^ (aBuilder instantiate: SpRoassalInspectorPresenter)
		canvas: self visualizeTimeLine;
		yourself
]

{ #category : 'accessing' }
CodexAnalyzer >> numberOfEvents [
	^ events size
]

{ #category : 'public - visualization' }
CodexAnalyzer >> visualizeTimeLine [
	"
	self example01
	"
	| canvas circles index box r separationLine |
	canvas := RSCanvas new.
	"ftd := events first timestamp asSeconds."
	
	index := 0.
	CAAbstractEvent allSubclassesDo: [ :cls |
		circles := RSCircle models: (self getAll: cls).
		circles color: Color random.
		canvas addAll: circles.
		circles @ RSPopup.
		RSNormalizer position
			shapes: circles;
			from: 5 @ (index * 30);
			to: 300 @ (index * 30);
			normalize: [ :evt | evt timestamp asSeconds @ (index * 30) ].
		
		cls == CATokenUsageRecord ifTrue: [ 
			RSNormalizer size
				shapes: circles;
				from: 5;
				to: 28;
				normalize: [ :ur | ur totalTokens ].
		].
		cls == CAEventMsg ifTrue: [ 
			RSNormalizer size
				shapes: circles;
				from: 5;
				to: 28;
				normalize: #lastTokenUsage.
		].
		
		separationLine := RSLine new from: (0 @ ((index + 0.5) * 30)); to: (300 @ ((index + 0.5) * 30)).
		canvas add: separationLine.
		index := index + 1.
	].
	
	box := RSBox new color: Color veryLightGray.
	canvas add: box.
	r := canvas encompassingRectangle.
	box translateTo: r center.
	box extent: r extent.
	box pushBack.
	box color: Color white.
	box border: (RSBorder new color: Color veryVeryLightGray).
	
	^ canvas @ RSCanvasController
]
