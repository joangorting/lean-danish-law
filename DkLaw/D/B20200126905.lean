import DkLaw.Basic

namespace DkLaw.D.B20200126905
open DkLaw

def law : Law :=
  ⟨"B20200126905", "/eli/lta/2020/1269", "BEKH",
   "Bekendtgørelse om godkendelse af nye motorkøretøjer og påhængskøretøjer dertil m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "8", 2⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 16, stk. 1", "3", 1⟩, ⟨"§ 16, stk. 1", "5", 1⟩, ⟨"§ 16, stk. 1", "7", 1⟩, ⟨"§ 16, stk. 1", "10", 1⟩, ⟨"§ 16, stk. 2", "3", 2⟩, ⟨"§ 16, stk. 2", "5", 2⟩, ⟨"§ 16, stk. 2", "7", 3⟩, ⟨"§ 16, stk. 2", "12", 0⟩, ⟨"§ 16, stk. 2", "13", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 19", "3", 0⟩, ⟨"§ 19", "5", 0⟩, ⟨"§ 19", "7", 1⟩, ⟨"§ 19", "7", 3⟩, ⟨"§ 19", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200126905
