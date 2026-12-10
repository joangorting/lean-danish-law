import DkLaw.Basic

namespace DkLaw.D.B20240053105
open DkLaw

def law : Law :=
  ⟨"B20240053105", "/eli/lta/2024/531", "BEKH",
   "Bekendtgørelse om indeksering af tilgodehavende feriemidler hos arbejdsgivere i perioden 1. juni 2023 til 31. maj 2024", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20240053105
