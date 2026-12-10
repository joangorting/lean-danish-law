import DkLaw.Basic

namespace DkLaw.D.B20170117405
open DkLaw

def law : Law :=
  ⟨"B20170117405", "/eli/lta/2017/1174", "BEKH",
   "Bekendtgørelse om tidsfrister for at gøre retten til automatisk sikkerhedsstillelse og betalingsforbehold gældende m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20170117405
