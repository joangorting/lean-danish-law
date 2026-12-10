import DkLaw.Basic

namespace DkLaw.D.B20200172805
open DkLaw

def law : Law :=
  ⟨"B20200172805", "/eli/lta/2020/1728", "BEKH",
   "Bekendtgørelse om brancheundergrupper i Arbejdsmarkedets Erhvervssikring", "",
   (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20200172805
