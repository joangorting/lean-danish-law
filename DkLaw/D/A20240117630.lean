import DkLaw.Basic

namespace DkLaw.D.A20240117630
open DkLaw

def law : Law :=
  ⟨"A20240117630", "/eli/lta/2024/1176", "LOVH",
   "Lov om indgåelse af aftale mellem Kongeriget Danmark og Kongeriget Sverige om visse skattespørgsmål", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20240117630
