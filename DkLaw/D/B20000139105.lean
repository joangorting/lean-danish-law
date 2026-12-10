import DkLaw.Basic

namespace DkLaw.D.B20000139105
open DkLaw

def law : Law :=
  ⟨"B20000139105", "/eli/lta/2000/1391", "BEKH",
   "Bekendtgørelse om opkrævning af renter og gebyrer for erindringsskrivelser vedr. for sen betaling", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000139105
