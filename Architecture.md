# System Architecture

__XRUserRoot__ is the base of the XRInteraction system, and uses an __XRUserRootConfig__ to specify device and controller setup. From there, __XRUserHead__ and __XRUserController__ represent the user's HMD headset and controllers respectively. The __XRInteractor__ components are combined as children of an __XRUserController__ in order to describe the different means by which that controller will interact with the world. The two primary means of interactors are the __XRLaserInteractor__ and the __XRProximityInteractor__. The __XRLaserInteractor__ shoots out a laser to grab, and interact, with objects at a distance. The __XRProximityInteractor__ interacts with all objects within a certain radius, this is used to implement grab mechanics. The __XRInteractor__ components will forward messages to the __XRInteractonReciever__ component. Implementation of the __XRInteractonReciever__ is how you create different interactions.

__XRInteractor__'s can be constrained to only interact on specific layers, and with specific tags. If an __XRInteractor__ is set to ignore a specific layer, it's Raycasts will completely pass through all object on that layer. If an __XRInteractor__ is set to only interact with specific tags, it's Raycasts will be blocked by colliders which do not have that tag.


![](XRInteraction.png)
