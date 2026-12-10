import DkLaw.Basic

namespace DkLaw.D.B20070026305
open DkLaw

def law : Law :=
  ⟨"B20070026305", "/eli/lta/2007/263", "BEKH",
   "Bekendtgørelse om ophævelse af teknisk forskrift, ansøgning om akkreditering til prøvning og kalibrering TF3 og bekendtgørelse, ansøgning om akkreditering til certificering, inspektion eller miljøveri", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20070026305
