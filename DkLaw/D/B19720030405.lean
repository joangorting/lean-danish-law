import DkLaw.Basic

namespace DkLaw.D.B19720030405
open DkLaw

def law : Law :=
  ⟨"B19720030405", "/eli/lta/1972/304", "BEKH",
   "Bekendtgørelse om straf for færdselsforseelser begået i udlandet. (* 1)", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19720030405
