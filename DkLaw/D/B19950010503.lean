import DkLaw.Basic

namespace DkLaw.D.B19950010503
open DkLaw

def law : Law :=
  ⟨"B19950010503", "/eli/lta/1995/105", "ANDH",
   "Anordning om visse forholdsregler mod Haiti (forbud mod indfrielse af fordringer)", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19950010503
