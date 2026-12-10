import DkLaw.Basic

namespace DkLaw.D.B20170152505
open DkLaw

def law : Law :=
  ⟨"B20170152505", "/eli/lta/2017/1525", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om udbetaling af dagpenge", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170152505
