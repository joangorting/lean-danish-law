import DkLaw.Basic

namespace DkLaw.D.B19900088605
open DkLaw

def law : Law :=
  ⟨"B19900088605", "/eli/lta/1990/886", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om statens teletjenester", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900088605
