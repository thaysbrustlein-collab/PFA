using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.SceneManagement;

public class LoadSceneOnEvent : MonoBehaviour
{
   
  public void PerformLoad(string sceneName)
    {
        SceneManager.LoadScene(sceneName);
    }

    public void PerformQuit ()
    {

    #if UNITY_EDITOR
            UnityEditor.EditorApplication.isPlaying = false; // Ferme le mode Play dans l'éditeur Unity
    #else
            Application.Quit(); 
    #endif
    }
    
    //merci !!
}
