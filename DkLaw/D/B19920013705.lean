import DkLaw.Basic

namespace DkLaw.D.B19920013705
open DkLaw

def law : Law :=
  ⟨"B19920013705", "/eli/lta/1992/137", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelser af koncessioner for Jydsk Telefon-Aktieselskab og Kjøbenhavns Telefon Aktieselskab", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920013705
