import DkLaw.Basic

namespace DkLaw.D.B20210072605
open DkLaw

def law : Law :=
  ⟨"B20210072605", "/eli/lta/2021/726", "BEKH",
   "Bekendtgørelse om fastsættelse af tidspunkt for digital udstedelse af beviser og genberegning af adgangsgivende eksamensresultat", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20210072605
