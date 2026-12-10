import DkLaw.Basic

namespace DkLaw.D.B19880051105
open DkLaw

def law : Law :=
  ⟨"B19880051105", "/eli/lta/1988/511", "BEKH",
   "Bekendtgørelse om patent på opfindelser af næringsmidler og patent på fremgangsmåder ved tilvirkning af næringsmidler (Næringsmiddelbekendtgørelsen)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19880051105
