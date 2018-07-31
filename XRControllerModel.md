# XRControllerModel.md

The _XRControllerModel_ represents the actual visual representation of an XR controller in the world. Whereas the [[XRUserController]] specifies how a User's controller with actually interact with the world. A _XRControllerModel_ is loaded into a [[XRUserRootConfig]] alongside a [[XRUserController]] and a [[XRInputMap]] in order to define all aspects of how a controller functions, and looks, in a 3D environment.

Default models for the Vive and Oculus controllers are provided in the Prefabs/ControllerModels directory.

The _XRUserController_ requires you to specify a Front Anchor transform. This represents the front point of the controller, from which things like a [[XRInteractor]] laser will be projected.

The _XRUserController_ also provides a reference to it's [[XRUserController]] through which you can subscribe to different inputs in order to drive visual changes on the actual controller model based on input.
