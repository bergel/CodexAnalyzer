Class {
	#name : 'CATokenUsageRecord',
	#superclass : 'CAAbstractEvent',
	#category : 'CodexAnalyzer',
	#package : 'CodexAnalyzer'
}

{ #category : 'as yet unclassified' }
CATokenUsageRecord class >> typeValue [
	^ 'token_usage_record'
]

{ #category : 'accessing' }
CATokenUsageRecord >> totalTokens [
	^ (payload at: 'thread_token_usage') at: 'total_tokens'
]
