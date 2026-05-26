using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Events;
using UnityEngine.InputSystem;
using UnityEngine.Windows;
using static UnityEngine.GraphicsBuffer;

public class CustomUI : MonoBehaviour
{

    /* variable qui selectionne le bouton par defaut 
     * recup les input (haut et bas manette) --> changer de bouton (OnUp onDown) 
     * transition = Onout bouton precedent et Onover bouton actuel 
     * interagir = oninteract bouton actuel 
     * rajouter sur bouton raycastable qui appelle une f dans custom Ui pour forcer un changeent de bouton 
     * */

    [SerializeField] CustomUIElement currentUIElement;
    General inputActions;
    Vector2 moveInput;
    [SerializeField] float inputCoolDown = 0.7f;
    float inputCoolDownTimer;
    bool waitForNextFrame = true;


     void OnEnable()
    {
        waitForNextFrame = true;
    }

    

    void Start()
    {
        if (currentUIElement == null)
        {
            currentUIElement = GetComponentInChildren<CustomUIElement>();
        }
        currentUIElement.OnOver();

        inputActions = new General();
        inputActions.Enable();
        inputActions.Controles.Move.performed += OnMove;
        inputActions.Controles.Move.canceled += OnMove;
        inputActions.Controles.Confirm.started += OnInteract;
    }

    
     
    
     void OnMove(InputAction.CallbackContext ctx)
    {
        

        if (gameObject.activeInHierarchy && waitForNextFrame == false)
        {
            moveInput = ctx.ReadValue<Vector2>();
        }
        else
        {
            moveInput=Vector2.zero;
        }


        }

    public void SelectUIElement(CustomUIElement target)
    {
        currentUIElement.OnOut();
        currentUIElement = target;
        currentUIElement.OnOver();

        
    }

    void OnInteract(InputAction.CallbackContext ctx)
    {
        if (gameObject.activeInHierarchy && waitForNextFrame == false)
        {
            if (currentUIElement != null)
            {
                currentUIElement.OnInteract();
                Debug.Log(currentUIElement.name);
            }
        }
        
        

        

    }
     

    void Update()
    {
        inputCoolDownTimer += Time.deltaTime;
        if (inputCoolDownTimer > inputCoolDown)
        {
            inputCoolDownTimer = 0;
            if (moveInput.y > 0.5)
            {
                if (currentUIElement.onUp != null)
                {
                    SelectUIElement(currentUIElement.onUp);
                }
                
            }
            else if (moveInput.y < -0.5)
            {
                if (currentUIElement.onDown != null)
                {
                    SelectUIElement(currentUIElement.onDown);
                }
                
            }
            else if (moveInput.x > 0.5)
            {
                if (currentUIElement.onRight != null)
                {
                    SelectUIElement(currentUIElement.onRight); 
                }

            }

            else if (moveInput.x < -0.5)
            {
                if (currentUIElement.onLeft != null)
                {
                    SelectUIElement(currentUIElement.onLeft);
                }

            }


        }
        
        

    }

    void LateUpdate()
    {
        waitForNextFrame = false;
    }
}
