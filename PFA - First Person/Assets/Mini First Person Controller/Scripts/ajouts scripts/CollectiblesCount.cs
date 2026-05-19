using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.Events;
using TMPro;
using UnityEngine.UIElements;

public class CollectiblesCount : MonoBehaviour
{

    [SerializeField] UnityEvent onComplete;
    int count =0;
    [SerializeField] int countMax; 

    [SerializeField] TMP_Text textCount;


    void Start()
    {
        countMax = transform.childCount;
        textCount.text = "" + count + "/" + countMax;
    }

    public void Compteur(int countElt)
    {
        count += countElt;
        textCount.text = "" + count + "/" + countMax;
        if (count == countMax)
        {
            onComplete?.Invoke ();
        }


      


    }
}
