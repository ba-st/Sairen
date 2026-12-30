Class {
	#name : 'BaselineOfSairen',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfSairen',
	#package : 'BaselineOfSairen'
}

{ #category : 'baselines' }
BaselineOfSairen >> baseline: spec [

	<baseline>
	spec for: #pharo do: [
			self
				setUpDependencies: spec;
				setUpPackages: spec.

			spec
				group: 'CI' with: 'Tests';
				group: 'Dependent-SUnit-Extensions' with: 'Willow-SUnit';
				group: 'Examples' with: #( 'Deployment' 'Sairen-Examples' );
				group: 'Development' with: #( 'Tests' 'Examples' );
				group: 'default' with: 'Development'
		]
]

{ #category : 'accessing' }
BaselineOfSairen >> projectClass [

	^ MetacelloCypressBaselineProject
]

{ #category : 'baselines' }
BaselineOfSairen >> setUpDependencies: spec [

  spec
    baseline: 'Buoy' with: [ spec repository: 'github://ba-st/Buoy:v9' ];
    project: 'Buoy-Deployment' copyFrom: 'Buoy' with: [ spec loads: 'Deployment' ].
  spec
    baseline: 'ZincHTTPComponents' with: [ spec repository: 'github://svenvc/zinc' ];
    project: 'Zinc-Core' copyFrom: 'ZincHTTPComponents' with: [ spec loads: 'Core' ].
  spec
    baseline: 'NeoJSON' with: [ spec repository: 'github://ba-st-dependencies/NeoJSON:v21' ];
    project: 'NeoJSON-Deployment' copyFrom: 'NeoJSON' with: [ spec loads: 'Deployment' ].
  spec
    baseline: 'Willow' with: [ spec repository: 'github://ba-st/Willow:v17' ];
    project: 'Willow-Deployment' copyFrom: 'Willow' with: [ spec loads: 'Deployment' ];
    project: 'Willow-SUnit' copyFrom: 'Willow' with: [ spec loads: 'Dependent-SUnit-Extensions' ].
  spec
    baseline: 'WillowBootstrap' with: [ spec repository: 'github://ba-st/Willow-Bootstrap:v16' ];
    project: 'Willow-Bootstrap-Deployment'
    copyFrom: 'WillowBootstrap'
    with: [ spec loads: 'Deployment' ].
  spec
    baseline: 'WillowSpinKit' with: [ spec repository: 'github://ba-st/Willow-SpinKit:v12' ];
    project: 'Willow-SpinKit-Deployment'
    copyFrom: 'WillowSpinKit'
    with: [ spec loads: 'Deployment' ]
]

{ #category : 'baselines' }
BaselineOfSairen >> setUpPackages: spec [

	spec
		package: 'Sairen-Model'
		with: [ spec requires: #( 'Buoy-Deployment' 'Zinc-Core' 'NeoJSON-Deployment' ) ];
		group: 'Deployment' with: 'Sairen-Model';
		package: 'Sairen-Gemini' with: [ spec requires: #( 'Sairen-Model' ) ];
		group: 'Deployment' with: 'Sairen-Gemini';
		package: 'Sairen-Ollama' with: [ spec requires: #( 'Sairen-Model' ) ];
		group: 'Deployment' with: 'Sairen-Ollama';
		package: 'Sairen-Cursor' with: [ spec requires: #( 'Sairen-Model' ) ];
		group: 'Deployment' with: 'Sairen-Cursor';
		package: 'Sairen-Examples' with: [
				spec requires:
						#( 'Sairen-Model' 'Willow-Deployment' 'Willow-Bootstrap-Deployment'
						   'Willow-SpinKit-Deployment' )
			];
		group: 'Examples' with: 'Sairen-Examples';
		package: 'Sairen-UI' with: [ spec requires: #( 'Sairen-Examples' ) ];
		group: 'Examples' with: 'Sairen-UI';
		package: 'Sairen-Gemini-Tests' with: [ spec requires: #( 'Sairen-Gemini' ) ];
		group: 'Tests' with: 'Sairen-Gemini-Tests';
		package: 'Sairen-Ollama-Tests' with: [ spec requires: #( 'Sairen-Ollama' ) ];
		group: 'Tests' with: 'Sairen-Ollama-Tests';
		package: 'Sairen-Examples-Tests' with: [ spec requires: #( 'Willow-SUnit' 'Sairen-Examples' ) ];
		group: 'Tests' with: 'Sairen-Examples-Tests'
]
