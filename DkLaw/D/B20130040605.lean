import DkLaw.Basic

namespace DkLaw.D.B20130040605
open DkLaw

def law : Law :=
  ⟨"B20130040605", "/eli/lta/2013/406", "BEKH",
   "Bekendtgørelse om tilladelse til frikommuneforsøg i medfør af lov om planlægning", "",
   (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20130040605
