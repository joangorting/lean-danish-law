import DkLaw.Basic

namespace DkLaw.D.A19930035530
open DkLaw

def law : Law :=
  ⟨"A19930035530", "/eli/lta/1993/355", "LOVH",
   "Lov om Danmarks tiltrædelse af Edinburgh-Afgørelsen og Maastricht-Traktaten (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A19930035530
