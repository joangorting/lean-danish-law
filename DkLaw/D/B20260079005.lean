import DkLaw.Basic

namespace DkLaw.D.B20260079005
open DkLaw

def law : Law :=
  ⟨"B20260079005", "/eli/lta/2026/790", "BEKH",
   "Bekendtgørelse om delegation af socialministerens beføjelser i visse sager med krav om erstatning fra og anerkendelsessøgsmål mod Socialministeriet", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20260079005
