import DkLaw.Basic

namespace DkLaw.D.B20200175905
open DkLaw

def law : Law :=
  ⟨"B20200175905", "/eli/lta/2020/1759", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om nedsættelse af pristillæg til biogas til elproduktion og opgradering", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200175905
