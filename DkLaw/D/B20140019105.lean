import DkLaw.Basic

namespace DkLaw.D.B20140019105
open DkLaw

def law : Law :=
  ⟨"B20140019105", "/eli/lta/2014/191", "BEKH",
   "Bekendtgørelse om undtagelse af selskaber fra lov om offentlighed i forvaltningen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140019105
