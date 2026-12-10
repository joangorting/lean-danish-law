import DkLaw.Basic

namespace DkLaw.D.B20230057005
open DkLaw

def law : Law :=
  ⟨"B20230057005", "/eli/lta/2023/570", "BEKH",
   "Bekendtgørelse om indeksering af tilgodehavende feriemidler hos arbejdsgivere i perioden 1. juni 2022 til 31. maj 2023", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230057005
