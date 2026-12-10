import DkLaw.Basic

namespace DkLaw.D.B20180033105
open DkLaw

def law : Law :=
  ⟨"B20180033105", "/eli/lta/2018/331", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om bemyndigelse til at afholde prøver samt udstede og tilbagekalde certifikater og kaldesignaler", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20180033105
