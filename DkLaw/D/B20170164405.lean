import DkLaw.Basic

namespace DkLaw.D.B20170164405
open DkLaw

def law : Law :=
  ⟨"B20170164405", "/eli/lta/2017/1644", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om erhvervsuddannelsen til metalsmed", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170164405
