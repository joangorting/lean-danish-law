import DkLaw.Basic

namespace DkLaw.D.A19890084930
open DkLaw

def law : Law :=
  ⟨"A19890084930", "/eli/lta/1989/849", "LOVH",
   "Lov om ophævelse af forskellige støttelove under Landbrugsministeriets område", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19890084930
