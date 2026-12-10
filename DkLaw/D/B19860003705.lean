import DkLaw.Basic

namespace DkLaw.D.B19860003705
open DkLaw

def law : Law :=
  ⟨"B19860003705", "/eli/lta/1986/37", "BEKH",
   "BEKENDTGØRELSE AF AFTALE I henhold til punkt 20 i aftale af 18. oktober 1979 mellem Danmark og Grønland om bistand i skattesager (dobbeltbeskatningsaftalens art. 26)", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19860003705
