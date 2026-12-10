import DkLaw.Basic

namespace DkLaw.D.B20180126405
open DkLaw

def law : Law :=
  ⟨"B20180126405", "/eli/lta/2018/1264", "BEKH",
   "Bekendtgørelse om ambulancer og uddannelse af ambulancepersonale m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 7, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "13", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "12", 0⟩, ⟨"§ 3, stk. 2", "7", 0⟩, ⟨"§ 3, stk. 2", "15", 3⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 2", "3", 3⟩, ⟨"§ 5, stk. 1", "5", 6⟩, ⟨"§ 5, stk. 7", "5", 1⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 9, stk. 1", "8", 1⟩, ⟨"§ 9, stk. 2", "5", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 13, stk. 4", "4", 0⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "13", 0⟩, ⟨"§ 15, stk. 3", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180126405
