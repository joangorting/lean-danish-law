import DkLaw.Basic

namespace DkLaw.D.A20250175130
open DkLaw

def law : Law :=
  ⟨"A20250175130", "/eli/lta/2025/1751", "LOVH",
   "Lov om undtagelse fra regulering på Erhvervsministeriets ressort for internationale finansielle institutioner med virke i Grønland", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20250175130
