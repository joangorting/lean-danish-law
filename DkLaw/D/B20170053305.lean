import DkLaw.Basic

namespace DkLaw.D.B20170053305
open DkLaw

def law : Law :=
  ⟨"B20170053305", "/eli/lta/2017/533", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om skiltning med organiseret rabat eller anden særlig fordel", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170053305
