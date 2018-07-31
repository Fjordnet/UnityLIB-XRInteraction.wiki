# XRInteractor

Within the system are the base abstractions of an Interactor and an Interaction.  A _XRInteractor_ broadcasts an unified set messages and data to a [[XRInteractionEventReceiver]], which then does what it wishes with this data to produce any desired interaction.

_XRInteractor_ components are added as children of an [[XRUserController]]. See the prefab 'StandardUserController' for a preconfigured example.

There is an _XRInteractor_ component for each means by which the controller broadcasts input data. So far the library contains:

| Component | Description |
| ------ | ------ |
| _XRLaserInteractor_ | Shoots out a straight laser, forwards events to what it touches. Relies on Physics.Raycast |
| _XRProximityInteractor_ | Forwards events to all objects within a certain distance to the controller, can be used for implementing grab behaviors. Relies on Physics.OverlapSphere |
| _XRFlexLaserInteractor_ | A laser that can bend and flex, setting its gravity property will make it droop towards the ground enabling a teleportation arc via the _XRTeleporter_ component. However it's implementation in generic, and can be used to forward input data in the same manner as any _XRInteractor_ |
| _XRUnityUILaserInteractor_ | Shoots a laser that enables interaction with Unity UI. |

The _XRInteractor_ components broadcast an unified set of data and messages which are recieved by the [[XRInteractionEventReceiver]]. This data and these messages contain many of the common abstractions found in other systems like OnEnter, OnExit, OnButtonUp, OnButtonDown, but also contain considerably more data than typical. This is done so that [[XRInteractionEventReceiver]] has to do as little calculation as possible, allowing most interactions to be implemented by simple routing of data already calculated by the various _XRInteractor_ components.

The _XRInteractor_ components share these common configurable options through the inspector.

| Property | Description |
| ------ | ------ |
| Enable Buttons | You can specify a button which will enable this interactor, 'Nothing' means it will always be on. This enables you to specify a button, and upon pressing that the button, the interactor will be enabled. For example the Teleport function relies on this to turn on the teleportation _XRFlexLaserInteractor_ when the joystick button is pressed |
| Solo Condition | This specifies a condition by which this _XRInteractor_ will disable all other _XRInteractor_'s on this controller, "soloing" this _XRInteractor_ and having it be the only one operating. |
| Interaction Layer Mask | The layer which this _XRInteractor_ will interact with. The _XRInteractor_ will completely pass through layers which it is not set to interact with |
| Interaction Tag Mask | Which GameObject tags this _XRInteractor_ will interact with. If an _XRInteractor_ hits a GameObject which does not have a tag it is allowed to interact with, that GameObject will block the _XRInteractor_. Aside from making [[XRInteractionEventReceiver]]s only respond to certain buttons, this is how you can constrain a _XRInteractionEventReceiver_ to only recieve messages from certain _XRInteractors. For example, you would make a 'XRGrab' GameObject tag, set a _XRProximityInteractor_ to only interact with that tag, then set any GameObject with a _XRInteractionEventReceiver_ to have the 'XRGrab' tag. The _XRProximityInteractor_ will be able to interact with it, and grab it, whereas an _XRLaserInteractor_ will not.
| Forward Button Events | Specify which button events will be forward through this _XRInteractor_. For example if your _XRLaserInteractor_ is to only interact with things via the Trigger button clicking on them, only send the Trigger Button events. If however you want a _XRProximityInteractor_ to be able to pick up an object with the Grab Button, and fire an action on that object with the Trigger Button. Then you would want to forward both the Grab Button and the Trigger Button events. The _XRInteractionEventReceiver_ which recieves those events will have to internally discern between Trigger Button and Grab Button events and implement the appropriate logic for the appropriate button. To see an example of this, view the _XRSpawnerInteraction_ component, which is used to fire bullets from a grabbed gun in the example scene. |
