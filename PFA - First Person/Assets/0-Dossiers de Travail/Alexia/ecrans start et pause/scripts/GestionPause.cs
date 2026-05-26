using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.InputSystem;
using UnityEngine.Events;

public class GestionPause : MonoBehaviour
{

    General controles;
    [SerializeField] UnityEvent onPause;
    [SerializeField] UnityEvent onResume;
    bool isPaused = false;
    public static GestionPause instance;

     void Awake()
    {
        instance = this;
    }

    //pouvoir voir une valeur dans un autre script en la gardant privée --> pas modifiable ailleurs 
    public bool GetIsPaused()
    {
        return isPaused;
    }

    void Start()
    {
        controles = new General();
        controles.Enable();
        controles.Controles.Pause.started += OnPause;
    }



    void OnPause (InputAction.CallbackContext ctx)
    {
        if (isPaused== true)
        {
            isPaused = false;
            onResume?.Invoke();
        }
        else
        {
            isPaused = true;
            onPause?.Invoke();
        }
    }

    public void Resume()
    {
        onResume?.Invoke();
        isPaused = false;
    }

    void Update()
    {
        
    }
}
