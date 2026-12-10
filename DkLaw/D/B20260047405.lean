import DkLaw.Basic

namespace DkLaw.D.B20260047405
open DkLaw

def law : Law :=
  ⟨"B20260047405", "/eli/lta/2026/474", "BEKH",
   "Bekendtgørelse om indeksering af tilgodehavende feriemidler hos arbejdsgivere i perioden 1. juni 2025 til 31. maj 2026", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260047405
