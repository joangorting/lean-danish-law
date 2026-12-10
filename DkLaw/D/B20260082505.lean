import DkLaw.Basic

namespace DkLaw.D.B20260082505
open DkLaw

def law : Law :=
  ⟨"B20260082505", "/eli/lta/2026/825", "BEKH",
   "Bekendtgørelse om fælles dataansvar i forbindelse med administration af befordringsrabat til uddannelsessøgende i ungdomsuddannelser m.v.", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260082505
