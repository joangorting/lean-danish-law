import DkLaw.Basic

namespace DkLaw.D.B20260117105
open DkLaw

def law : Law :=
  ⟨"B20260117105", "/eli/lta/2026/1171", "BEKH",
   "Bekendtgørelse om ændring af bilag 2 til lov om miljøvurderinger", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260117105
