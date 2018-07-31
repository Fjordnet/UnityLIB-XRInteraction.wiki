# XRUserRoot

This is the entry point into the entire system. This is the only component you need to place in your scene in your order to load an XR user into the environment. This is the component you would access via `FindObjectOfType<XRUserRoot>` in order to get to the [[XRUserHead]] to fade the player's view, or the [[XRUserController]] in order to subscribe to input events. You would also access this component and use its `TweenToPosition` and `TweenTranslation` methods in order to move the user around the world.

The _XRUserRoot_ contains an array of [[XRUserRootConfig]] components. Each [[XRUserRootConfig]] contains a configuration for a different headset, the [[XRUserRoot]] will detect which headset is being used and then search for a corresponding [[XRUserRootConfig]] to load all the necessary components for that headset.

There are two pre-configured _XRUserRoot_ prefabs located in 'Prefabs/User' name 'StandardUserRoot' and 'GrabUserRoot'. 'StandardUserRoot' contains a setup which enables you to grab object, interact with object via a laser, interact with Unity UI via  laser, and teleport. 'GrabUserRoot' allows all of the same things, except you cannot interact with object via a laser.
