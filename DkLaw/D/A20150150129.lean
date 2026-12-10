import DkLaw.Basic

namespace DkLaw.D.A20150150129
open DkLaw

def law : Law :=
  ⟨"A20150150129", "/eli/lta/2015/1501", "LBKH",
   "Bekendtgørelse af lov om inddragelse af dele af søterritoriet under de for de ferske vande gældende retsregler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"repealed", 0, []⟩ .leaf)) "5" ⟨"repealed", 0, []⟩ (.node (.node .leaf "6" ⟨"repealed", 0, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 7", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20150150129
