using System.Collections;
using System.Collections.Generic;
using Unity.VisualScripting;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.InputSystem.HID;
using UnityEngine.Events;


public class CustomUIElement : MonoBehaviour
{
    /*event on over , on out , on interact (raycastable)
     
     * event appeles par customui 
      
     * chaque cU elt --> variable doit montrer les boutons autour  (onUp onDown)
     
     * RAYCAST = souris 
  
     
    */

    [SerializeField] UnityEvent  onOver;
    [SerializeField] UnityEvent onOut;
    [SerializeField] UnityEvent onInteract;
    public CustomUIElement onUp;
    public CustomUIElement onDown;
    public CustomUIElement onLeft;
    public CustomUIElement onRight;








    public void OnInteract()
    {

        onInteract?.Invoke();

        

    }

    public void OnOut() 
    {
        onOut?.Invoke();
    }

    public void OnOver()
    {
        onOver?.Invoke();
    }



   
}
