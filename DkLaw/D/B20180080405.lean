import DkLaw.Basic

namespace DkLaw.D.B20180080405
open DkLaw

def law : Law :=
  ⟨"B20180080405", "/eli/lta/2018/804", "BEKH",
   "Bekendtgørelse om varetagelsen af told- og skatteforvaltningens opgaver", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180080405
