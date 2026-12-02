Class {
	#name : 'CodexAnalyzerTest',
	#superclass : 'TestCase',
	#category : 'CodexAnalyzer',
	#package : 'CodexAnalyzer'
}

{ #category : 'tests' }
CodexAnalyzerTest >> testBasic [
	| ca evt |
	ca := CodexAnalyzer new.
	ca importJSONText: CodexAnalyzerData new data1.
	self assert: ca numberOfEvents equals: 46.
	
	evt := ca events first.
	self assert: evt class equals: CASessionMeta.
	self assert: evt ordinal equals: 0.
	self assert: evt timestamp equals: (DateAndTime fromString: '2026-12-01T13:02:47.742Z').
	
	self assert: (ca allTokenUsageRecords allSatisfy: [ :each | each class == CATokenUsageRecord ])
]

{ #category : 'tests' }
CodexAnalyzerTest >> testEmpty [ 
	| ca |
	ca := CodexAnalyzer new.
	self assert: ca numberOfEvents equals: 0
]

{ #category : 'tests' }
CodexAnalyzerTest >> testFetchingClass [
	self assert: (CAAbstractEvent classForType: 'session_meta') equals: CASessionMeta.
	self assert: (CAAbstractEvent classForType: 'event_msg') equals: CAEventMsg.
	self assert: (CAAbstractEvent classForType: 'response_item') equals: CAResponseItem.
	self assert: (CAAbstractEvent classForType: 'turn_context') equals: CATurnContext.
	self assert: (CAAbstractEvent classForType: 'token_usage_record') equals: CATokenUsageRecord.	
	self assert: (CAAbstractEvent classForType: 'world_state') equals: CAWorldState.
]
