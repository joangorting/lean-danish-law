import DkLaw.Basic

namespace DkLaw.D.B19920117705
open DkLaw

def law : Law :=
  ⟨"B19920117705", "/eli/lta/1992/1177", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om afgifter for de af Fiskeriministeriet autoriserede virksomheder", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19920117705
