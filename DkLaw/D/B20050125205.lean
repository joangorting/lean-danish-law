import DkLaw.Basic

namespace DkLaw.D.B20050125205
open DkLaw

def law : Law :=
  ⟨"B20050125205", "/eli/lta/2005/1252", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om registrering m.v. af færdigfremstillede veterinære lægemidler, der ikke er farmaceutiske specialiteter", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20050125205
