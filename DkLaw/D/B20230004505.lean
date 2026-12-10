import DkLaw.Basic

namespace DkLaw.D.B20230004505
open DkLaw

def law : Law :=
  ⟨"B20230004505", "/eli/lta/2023/45", "BEKH",
   "Bekendtgørelse om delegation af kompetencen i kapitel 2 a i lov om offentlige veje m.v. til Sund & Bælt Holding A/S", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20230004505
