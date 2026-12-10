import DkLaw.Basic

namespace DkLaw.D.B19780053505
open DkLaw

def law : Law :=
  ⟨"B19780053505", "/eli/lta/1978/535", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om betalingstakster for embedslæger", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19780053505
