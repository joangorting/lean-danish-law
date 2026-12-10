import DkLaw.Basic

namespace DkLaw.D.A19810028330
open DkLaw

def law : Law :=
  ⟨"A19810028330", "/eli/lta/1981/283", "LOVH",
   "Lov om finansiel rekonstruktion af Det Danske Stålvalseværk A/S", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19810028330
