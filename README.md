# Living the Baltic: An agent-based model of human-animal-environment interaction under changing climatic scenarios in the Baltic Sea Basin  
[![DOI](https://zenodo.org/badge/1448132380.svg)](https://doi.org/10.5281/zenodo.24008075) [![NetLogo](https://img.shields.io/badge/Platform-NetLogo-red)](https://ccl.northwestern.edu/netlogo/) ![Status](https://img.shields.io/badge/Status-In_development-yellow)
## Overview

This repository contains an ongoing project that uses agent-based modelling (ABM) to investigate how climatic conditions and human hunting pressure affected harp seal populations in the prehistoric Baltic Sea.  
This project is being developed as part of the MA course *Agent-Based Modelling for Archaeologists*, taught at the University of Cologne (Germany). At the same time, 
it forms part of a broader doctoral research project, within the framework of the author’s doctoral studies at Stockholm University.

## Research problem
Academic literature on the Baltic Sea region has highlighted the clear dependence of hunter-gatherer groups on the sea and its resources, as well as their relationship with the marine environment. Similarly, terrestrial hunting practices, together with the mechanisms and technology that made it possible, has also been the subject of considerable attention.  
However, there is still scope to explore in greater depth how these practices were socially organised.
In this regard, further research is needed to determine which patterns and relationships were necessary for the hunting of marine and terrestrial mammals. Furthermore, we must continue to pay attention to the social relationships implicit in hunting practices.

## Model purpose
  
The aim is to develop, understand, apply and evaluate a basic model of harp seal (*Pagophilus groenlandicus*) population dynamics under different reproductive conditions and hunting pressures.

## Current scope
The scope of this model has been defined to address interactions which, whilst simple, are relevant to future model developments.
With this in mind, a deliberate decision was taken to consider only one species of mammal; to simplify environmental conditions by focusing on aspects essential  
to the species’ survival (the sea ice cover) and to consider only seals as agents, whilst representing human hunting pressure as a global parameter.
Similarly, the current model does not correspond to the study area in either time or space; this will be taken into account in future implementations.  
At this stage, the model uses an abstract temporal and spatial representation.
### In sum, this model includes:
- One agent type: the harp seal (*Pagophilus groenlandicus*)
- Population dynamics
- Ice conditions during the breeding season
- Reproduction and survival of pups
- Hunting-related mortality
- Natural mortality
- Population persistence, growth, decline and potential extirpation.

## Conceptual model

<img width="1337" height="862" alt="{FDB69A05-07FF-4029-B703-4E4FA0A5448A}" src="https://github.com/user-attachments/assets/1cc5be9e-a329-45e0-9896-873ad8f3f0f5" />

## Process flowchart

<img width="1747" height="995" alt="{86C69B18-B8BB-415A-98E9-DDF519638E18}" src="https://github.com/user-attachments/assets/1cc2b7d5-e97b-42e8-8619-6af0ae2f7b20" />

## State machine
<img width="1004" height="871" alt="{D88DFBE5-90ED-44DB-9A1C-C2C098862685}" src="https://github.com/user-attachments/assets/92560a09-eb5e-4bb4-9fc3-f196b5029ab2" />

## Implementation
The model is being developed in NetLogo ```(v.7.0.4)```.  
The ```breed``` has been defined as ```[seals seal]```.  
The ```global``` parameters are: ```[ hunting-deaths, pup-deaths, natural-deaths, births ]```.  

Six commands have been established:  
- ```to setup```: Creates the initial population as established by the user in the interface via a slider;
- ```to reproduction```: Calculates the ```births``` based on the ```reproduction-rate``` parameter;
- ```to ice-related-mortality```: Considering only the ```seals``` whose condition is ```pup?=TRUE```, an ```ifelse``` is applied to determine if they survive. To do this, it generates a random number between 0 and 1 ```(random-float 1)```: if the ```ice-persistence``` parameter is greater than that number, the pup survives, and its condition ```pup?``` changes to ```FALSE```. Otherwise, it adds 1 to the death record ```(pup-deaths)``` and the agent disappears via ```die```.
- ```to natural-mortality```: In line with the process flowchart, this command is executed after ```to ice-related-mortality```. Therefore, at this point there are no ```seals``` with the condition ```pup?=TRUE```, so this command applies to all agents equally. The command applies an ```if``` to determine if they survive. A random number between 0 and 1 ```(random-float 1)``` is generated: if the ```natural-mortality-rate``` parameter is less than that number, the agent survives. Otherwise, it adds one to the natural deaths record and the agent disappears via ```die```.
- ```to hunting-mortality```: Finally, following the same logic as the previous commands, the agents face the ```hunting-pressure-rate``` parameter. Here, an ```if``` is used to determine if they survive. A random number between 0 and 1 ```(random-float 1)``` is generated: if the parameter is less than the random number, the agent survives. Otherwise, it is added to the hunting deaths record and the agent disappears via ```die```.
- ```to go```: Command to start the simulation. It contains an ```if``` to automatically stop the simulation if ```count seals = 0```.

The current repository version ([v0.5.1](../../releases/tag/v0.5.1)) corresponds to the `verification baseline` model, which is used to verify the proper functionality of parameters, commands and model set up.
The full source code is available in the [model file](model/verification-baseline-v1.nlogox).  


## Verification

[Verification README](verification/README.md).  

## Future development

## References

## Development status

## License

This project is licensed under the MIT License.
See the [LICENSE](LICENSE) file for details.
## Citation  
If you use or adapt this model, please cite:
> Bastias, F. (2026). *Living the Baltic: An agent-based model of human-animal-environment interaction under changing climatic scenarios in the Baltic sea basin*. Version 0.5.
> DOI: https://doi.org/10.5281/zenodo.24008075

## Acknowledgements  
This repository was forked from: Angourakis, A. (2025). *CoDArchLab/Project2025_Template: Course repository template for Agent-based Modelling for Archaeologists.*  
This work was developed as part of the MA course *Agent-based Modelling for Archaeologists: From Concept to Application and Publication*,
taught by Andreas Angourakis at the University of Cologne.


