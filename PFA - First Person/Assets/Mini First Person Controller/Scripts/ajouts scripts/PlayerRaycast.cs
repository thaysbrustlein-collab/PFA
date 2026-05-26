using System.Collections;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerRaycast : MonoBehaviour
{
    Ray screenRay;
    RaycastHit hit;
    Raycastable refRaycastable;
    Raycastable currentRaycastable;
    

    [SerializeField] float distance = 100;
    [SerializeField] LayerMask raycastableMask;

    General controles;

    Vector2 mousePos;
    [SerializeField] bool useMousePos = false;
    Camera cam;

    [SerializeField] bool runIfPaused = true;

    
    void Start()
    {
        controles = new General();
        controles.Enable();

        controles.Controles.Interact.started += OnInteract;

        controles.Controles.Mouse.performed += ctx => mousePos = ctx.ReadValue<Vector2>();

        cam = GetComponent<Camera>();

    }
    

    void OnInteract(InputAction.CallbackContext ctx)
    {
        if (GestionPause.instance.GetIsPaused() == true && runIfPaused == false)
        {
            return;
        }
        if (currentRaycastable != null)
        {
            currentRaycastable.PerformOnInteract();
        }
        
    } 
    
    void Update()
    {

        if (GestionPause.instance.GetIsPaused() == true && runIfPaused == false)
        {
            return;
        }


        if (useMousePos)
        {
            screenRay = cam.ScreenPointToRay(new Vector3(mousePos.x, mousePos.y, distance));

        }
        else
        {
            screenRay = cam.ScreenPointToRay(new Vector3(Screen.width / 2, Screen.height / 2, distance));

        }



        if (Physics.Raycast(screenRay, out hit, distance, raycastableMask))
        {
            refRaycastable = hit.collider.gameObject.GetComponent<Raycastable>();
            if (refRaycastable != null)
            {
                if (refRaycastable != currentRaycastable)
                {
                    CheckCurrentRaycastable();

                    refRaycastable.PerformOnOver();
                    currentRaycastable = refRaycastable;
                }
            }
            else
            {
                CheckCurrentRaycastable();
            }
        }
        else
        {
            CheckCurrentRaycastable();
        }
    }
    void CheckCurrentRaycastable()
    {
        if (currentRaycastable != null)
        {
            currentRaycastable.PerformOnOut();
            currentRaycastable = null;
        }
    }
}


