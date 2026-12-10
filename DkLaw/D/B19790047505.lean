import DkLaw.Basic

namespace DkLaw.D.B19790047505
open DkLaw

def law : Law :=
  ⟨"B19790047505", "/eli/lta/1979/475", "BEKH",
   "Bekendtgørelse af aftale af 18. oktober 1979 mellem den danske regering og Grønlands landsstyre til undgåelse af dobbeltbeskatning m.v.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19790047505
