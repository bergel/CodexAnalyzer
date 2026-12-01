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
	| c |
	c := CodexAnalyzer new 
		importJSONText: (CodexAnalyzerData new data1);
		visualizeTimeLine.
	c inspect
]

{ #category : 'accessing' }
CodexAnalyzer >> allEvents [
	^ events select: [ :e | e class == CAEvent ] 
]

{ #category : 'accessing' }
CodexAnalyzer >> events [
	^ events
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
	"self example01"
	| canvas ftd circles |
	canvas := RSCanvas new.
	ftd := events first timestamp asSeconds.
	circles := RSCircle models: events.
	canvas addAll: circles.
	circles @ RSPopup.
	RSNormalizer position
		shapes: circles;
		from: 5;
		to: 300;
		normalize: [ :evt | evt timestamp asSeconds @ 0 ].
	
	^ canvas
]
