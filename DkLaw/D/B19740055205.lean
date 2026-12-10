import DkLaw.Basic

namespace DkLaw.D.B19740055205
open DkLaw

def law : Law :=
  ⟨"B19740055205", "/eli/lta/1974/552", "BEKH",
   "Bekendtgørelse om undtagelse af små mængder nuklear substans fra atomerstatningslovens bestemmelser.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19740055205
