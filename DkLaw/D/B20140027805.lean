import DkLaw.Basic

namespace DkLaw.D.B20140027805
open DkLaw

def law : Law :=
  ⟨"B20140027805", "/eli/lta/2014/278", "BEKH",
   "Bekendtgørelse om delegation af visse opgaver i relation til udarbejdelse af VVM-redegørelse for letbanen på Ring 3", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20140027805
