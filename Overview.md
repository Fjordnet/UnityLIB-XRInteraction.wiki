# XRInteraction-UnityLIB

## Introduction

#### Overview

The XRInteraction library provides all necessary logic, and abstractions, in order to interface and create behavior with any HMD and controller setup such as Vive, Oculus or Windows MR Headsets.

This Library provides similar abstraction to what is found in VRTK, Windows MR, or SteamVR libraries. However it has the unique quality of being built off of the XR interoperability built into Unity, so it does not carry a dependency to the Oculus, SteamVR nor Window MR SDK's. This is the only library necessary to import to interface with all devices. This library is being developed specifically for enterprise VR and realistic simulation. So there is a focus on enabling highly complex, and realistic, interactions versus more abstracted and simplified interactions found in many VR games.

#### Getting Started

###### Installation

1. Add submodule entries for Common and XRInteraction libraries.

```
git submodule add https://bitbucket.fjordnet.com/scm/virtualreality/unitylib-xrinteraction.git Assets/Fjord/UnityLIB-XRInteraction
git submodule add https://bitbucket.fjordnet.com/scm/virtualreality/unitylib-common.git Assets/Fjord/UnityLIB-Common
```

###### Setting up a User.

1. Drag the 'StandardUserRoot' prefab into your scene.
2. Press play. You should have a VR setup that will work on Vive, Oculus, or Windows MR headset. This setup comes pre-configured with the ability to interact via lasers, or grabbing. It also enables teleporting by pressing the joystick button.

###### Making an object interactable.

1. Click 'GameObject > 3D Object > Cube'.
2. In the Inspector click 'Add Component' and add an 'XRFreeMovementInteraction' component and also a 'Rigidbody' component.
3. Press play. You should be able to grab the cube with the lasers by holding the trigger button, and also grab by bringing hand near the cube and holding the grip button.

## System Overview

This system has been designed with a focus on enabling realism in interactions. Thus it is extremely configurable to allow any type of interaction. There is very little assumption in what your interactions will be. Rather than being thought of primarily as a library of interactions, it is more accurate to think of this library as a way to route data from XR controllers out into the 3D environment. You can configure it to route the data in any manner.

One specific example of what we mean by this, in other libraries you can find specific abstractions of 'Use' and 'Grab' hardcoded into components, this library carries no such assumptions. Rather, this system broadcasts controller input into the environment to be interpreted in any manner. This carries the unique benefit that a component which allows you to drag an object around at a distance via a laser is the same component which enables you to grab an object by nearest proximity.

We have provided pre-configured components and prefabs to enable you to get started quickly, such as the 'StandardUserRoot' prefab. But it should be understood these are pre-configured component compositions. Rearrangement, and reconfiguring of these components can produce much different behavior.

Following is an overview of the basic abstractions used to route XR controller data.

##### XRUserRoot Component

This is the entry point into the entire system. This is the only component you need to place in your scene in your order to load an XR user into the environment. This is the component you would access via FindObjectOfType<XRUserRoot> in order to get to the _XRUserHead_ or the _XRUserController_.

The _XRUserRoot_ contains an array of _XRUserRootConfig_ components. Each _XRUserRootConfig_ contains a configuration for a different headset, the _XRUserRoot_ will detect which headset is being used and then search for a corresponding _XRUserRootConfig_ to load all the necessary components for that headset.

For further explanation refer to the _XRUserRoot_ [[section|XRUserRoot]].

##### XRUserRootConfig Datum

Contains references to all the necessary prefabs and datums required to construct an XRUser in the game world for a particular headset and platform. You will have one XRUserRootConfig for each XR platform.

For further explanation refer to the _XRUserRootConfig_ [[section|XRUserRoot]].

##### XRInputMap Datum

An InputMap can be created for each type of controller, Touch, Vive, or Windows MR. An input map defines how the physical buttons of a controller should be routed to a unified set of input abstractions (i.e. Trigger Button, Grab Button, etc.). This allows your application to become independent of the specifics of the controller hardware it is resting on.

An InputMap can be created by going to "Assets > Create > XR Input Map". A selection of preconfigured InputMaps are located in "Datum/Mappings" for the Vive, Oculus and Windows MR controllers.

For further explanation refer to the _XRInputDatum_ [[section|XRInputMap]].

##### XRUserController Component

This represents a physical controller in the world. An _XRUserController_ must have _XRInteractor_'s placed on GameObjects which are children of it in order to define how the controller will interact with the world.

For further explanation refer to the _XRUserController_ [[section|XRUserController]].

##### XRInteractor Components

Within the system are the base abstractions of an Interactor and an Interaction.  An Interactor broadcasts an unified set messages and data to an Interaction, the interaction then does what it wishes with this data.

_XRInteractor_ components are added as children of an XRUserController. See the prefab 'StandardUserController' for a preconfigured example.

There is an _XRInteractor_ component for each means by which the controller broadcasts input data. So far the library contains:
- _XRLaserInteractor_
  - Shoots out a straight laser, forwards events to what it touches. Relies on Physics.Raycast.
- _XRProximityInteractor_
  - Forwards events to all objects within a certain distance to the controller, can be used for implementing grab behaviors. Relies on Physics.OverlapSphere.
- _XRFlexLaserInteractor_
  - A laser that can bend and flex, setting its gravity property will make it droop towards the ground enabling a teleportation arc via the _XRTeleporter_ component. However it's implementation in generic, and can be used to forward input data in the same manner as any _XRInteractor_.
- _XRUnityUILaserInteractor_
  - Shoots a laser that enables interaction with Unity UI.

For further explanation refer to the _XRInteractor_ section.

##### XRUserHead

The _XRUserRoot_ must have a _XRUserHead_ prefab specified. The _XRUserHead_ represents the actual head of the user, and contains the XR Unity Camera, as well as any other functionality related to the head. The default pre-configured _XRUserHead_ will automatically fade to black when you play your head through static colliders. You can also fade the view in and out, or flash colors and messages in the user's headset by accessing _XRUserHead.UI_.

##### XRInteractionReciever

This receives the events broadcast by the _XRInteractor_ components. Implement this class and override the appropriate methods, or subscribe to the appropriate events, to receive the data required to implement any interaction. The system comes with a the _XRPhysicsInteractor_ component which implements the necessary base functions for physically based interactions with objects, and also to enable an object to be an _Attachable_. The _XRFreeMovementInteraction_ implements a set of standard movement behaviors that you would use for picking up objects, or dragging them around with lasers.

For further explanation refer to the _XRInteractionReciever_ section.

#### Attachable & AttachableHolder

The system comes with
