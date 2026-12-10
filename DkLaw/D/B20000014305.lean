import DkLaw.Basic

namespace DkLaw.D.B20000014305
open DkLaw

def law : Law :=
  ⟨"B20000014305", "/eli/lta/2000/143", "BEKH",
   "Bekendtgørelse om henlæggelse af beføjelser vedr. regelfastsættelse for visse prøver til Søfartsstyrelsen og Statens Luftfartsvæsen", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20000014305
