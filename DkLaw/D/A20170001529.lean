import DkLaw.Basic

namespace DkLaw.D.A20170001529
open DkLaw

def law : Law :=
  ⟨"A20170001529", "/eli/lta/2017/15", "LBKH",
   "Bekendtgørelse af lov om indkøbsforeninger for mindre virksomheder i landdistrikterne", "",
   (.node (.node (.node (.node .leaf "1" ⟨"repealed", 0, []⟩ .leaf) "10" ⟨"repealed", 0, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"repealed", 0, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"repealed", 0, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "7 a" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"repealed", 0, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "7", 0⟩, ⟨"§ 2, stk. 1", "7", 3⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5", "7", 0⟩, ⟨"§ 7 a, stk. 1", "7", 3⟩, ⟨"§ 7 a, stk. 1", "7", 4⟩, ⟨"§ 9, stk. 2", "9", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170001529
