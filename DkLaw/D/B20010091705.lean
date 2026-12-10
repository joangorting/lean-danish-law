import DkLaw.Basic

namespace DkLaw.D.B20010091705
open DkLaw

def law : Law :=
  ⟨"B20010091705", "/eli/lta/2001/917", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om forbud mod indførsel af jordnødder m.m. med oprindelse i eller afsendt fra Egypten", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20010091705
