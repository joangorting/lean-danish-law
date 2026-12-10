import DkLaw.Basic

namespace DkLaw.D.A19360025430
open DkLaw

def law : Law :=
  ⟨"A19360025430", "/eli/lta/1936/254", "LOVH",
   "Lov om Guldklausuler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19360025430
