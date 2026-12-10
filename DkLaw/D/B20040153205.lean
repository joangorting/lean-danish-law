import DkLaw.Basic

namespace DkLaw.D.B20040153205
open DkLaw

def law : Law :=
  ⟨"B20040153205", "/eli/lta/2004/1532", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om sejlads med skibe med 13 m dybgang eller derover til visse danske havne", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20040153205
