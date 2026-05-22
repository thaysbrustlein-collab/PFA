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
     * 
     * chaque cU elt --> variable doit montrer les boutons autour  (onUp onDown)
     * 
     * 
     * RAYCAST = souris 
     * 
     * (aussi j'ai piqué l'entièreté du raycast ) 
     * 
    */

    [SerializeField] UnityEvent  onOver;
    [SerializeField] UnityEvent onOut;
    [SerializeField] UnityEvent onInteract;
    public CustomUIElement onUp;
    public CustomUIElement onDown;




    /* variables à instancier au début
     
     
    Ray screenRay;
    RaycastHit hit;
    Raycastable refRaycastable;
    Raycastable currentRaycastable;

    [SerializeField] float distance = 100;
    [SerializeField] LayerMask raycastableMask;


    */
    //public static List<string> listeBoutons = new List<string>();     //tableau avec chaque bouton récupéré dans les enfants du parent all (en considérant que le script est sur le parent)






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
