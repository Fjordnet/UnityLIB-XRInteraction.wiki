# XRUserHead

The _XRUserRoot_ must have a _XRUserHead_ prefab specified. The _XRUserHead_ represents the actual head of the user, and contains the XR Unity Camera, as well as any other functionality related to the head.

The default pre-configured UserHead prefab in the Prefabs/User directory will automatically fade to black when you place your head through static colliders. You can also fade the view in and out, or flash colors and messages in the user's headset via:

```
XRUserHead.UI.FadeInView
XRUserHead.UI.FadeOutView
XRUserHead.UI.FlashColor
XRUserHead.UI.FlashTemporaryMessage
```
The font and positioning of messages can be changed, or additional graphics added, by altering the HeadCanvas UI which is a child of the UserHead prefab located in Prefabs/User.

A _XRUserHead_ prefab must be specified on a [[XRUserRoot]] in order to have it loaded into the environment.
