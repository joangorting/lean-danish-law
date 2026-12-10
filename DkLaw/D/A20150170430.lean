import DkLaw.Basic

namespace DkLaw.D.A20150170430
open DkLaw

def law : Law :=
  ⟨"A20150170430", "/eli/lta/2015/1704", "LOVH",
   "Lov om indfødsrets meddelelse", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.A20150170430
