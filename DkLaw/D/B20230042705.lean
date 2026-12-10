import DkLaw.Basic

namespace DkLaw.D.B20230042705
open DkLaw

def law : Law :=
  ⟨"B20230042705", "/eli/lta/2023/427", "BEKH",
   "Bekendtgørelse om delegation af kompetencen i kapitel 6a i jernbaneloven til Sund & Bælt Holding A/S", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230042705
