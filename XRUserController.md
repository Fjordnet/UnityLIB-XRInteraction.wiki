# XRUserController

This represents a physical controller in the world. An _XRUserController_ must have [[XRInteractor]]'s placed on GameObjects which are children of it in order to define how the controller will interact with the world.

Example Hiearchy:
```
StandardUserController
├── UIInteractor
├── LaserInteractor
├── ProximityInteractor
└── TeleportInteractor
```

You may freely add, or remove, or change the [[XRInteractor]] components in order to produce _XRUserController_'s which behave differently, or produce different visual.

The visual model for the controller is specified via the [[XRControllerModel]]. This allows you to reuse the same _XRUserController_ setup with different controller models.

A XRUserController is loaded into a [[XRUserRootConfig]] alongside a [[XRControllerModel]] and a [[XRInputMap]] in order to define all aspects of how a controller functions, and looks, in a 3D environment. 
