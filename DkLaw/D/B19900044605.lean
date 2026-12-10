import DkLaw.Basic

namespace DkLaw.D.B19900044605
open DkLaw

def law : Law :=
  ⟨"B19900044605", "/eli/lta/1990/446", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om kaninskuer og udstillinger af kaniner", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900044605
