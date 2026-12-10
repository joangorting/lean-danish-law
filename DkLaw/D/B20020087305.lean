import DkLaw.Basic

namespace DkLaw.D.B20020087305
open DkLaw

def law : Law :=
  ⟨"B20020087305", "/eli/lta/2002/873", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om behandling af sager om børnebidrag", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20020087305
