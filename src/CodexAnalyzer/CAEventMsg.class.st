Class {
	#name : 'CAEventMsg',
	#superclass : 'CAAbstractEvent',
	#category : 'CodexAnalyzer',
	#package : 'CodexAnalyzer'
}

{ #category : 'as yet unclassified' }
CAEventMsg class >> typeValue [
	^ 'event_msg'
]

{ #category : 'accessing' }
CAEventMsg >> lastTokenUsage [
	^ ((payload at: 'info' ifAbsent: [ ^ 0 ]) at: 'last_token_usage') at: 'total_tokens'
]
