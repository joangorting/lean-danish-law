import DkLaw.Basic

namespace DkLaw.D.B20170164505
open DkLaw

def law : Law :=
  ⟨"B20170164505", "/eli/lta/2017/1645", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om erhvervsuddannelsen til frontline radio-tv-supporter", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170164505
