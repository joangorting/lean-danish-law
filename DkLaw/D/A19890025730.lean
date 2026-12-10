import DkLaw.Basic

namespace DkLaw.D.A19890025730
open DkLaw

def law : Law :=
  ⟨"A19890025730", "/eli/lta/1989/257", "LOVH",
   "Lov om statsgaranti for obligationslån optaget af Færøernes Realkreditinstitut", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19890025730
