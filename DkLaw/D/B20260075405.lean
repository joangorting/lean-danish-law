import DkLaw.Basic

namespace DkLaw.D.B20260075405
open DkLaw

def law : Law :=
  ⟨"B20260075405", "/eli/lta/2026/754", "BEKH",
   "Bekendtgørelse om obligatorisk efteruddannelse af verifikatorer", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 5, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 6, stk. 1", "2", 2⟩, ⟨"§ 8, stk. 2", "3", 1⟩, ⟨"§ 8, stk. 2", "2", 2⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 15", "3", 1⟩, ⟨"§ 16, stk. 1", "2", 2⟩, ⟨"§ 16, stk. 3", "9", 0⟩, ⟨"§ 17, stk. 2", "2", 2⟩, ⟨"§ 17, stk. 3", "3", 2⟩, ⟨"§ 18, stk. 2", "2", 1⟩, ⟨"§ 18, stk. 2", "2", 2⟩, ⟨"§ 19", "16", 0⟩, ⟨"§ 21, stk. 1", "3", 1⟩, ⟨"§ 21, stk. 1", "2", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "3", 1⟩, ⟨"§ 21, stk. 3", "2", 0⟩, ⟨"§ 21, stk. 4", "22", 0⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 21, stk. 4", "21", 3⟩, ⟨"§ 21, stk. 5", "2", 0⟩, ⟨"§ 23, stk. 4", "4", 0⟩, ⟨"§ 23, stk. 4", "6", 0⟩, ⟨"§ 23, stk. 4", "7", 0⟩, ⟨"§ 23, stk. 4", "10", 0⟩, ⟨"§ 23, stk. 4", "12", 0⟩, ⟨"§ 23, stk. 4", "13", 0⟩, ⟨"§ 23, stk. 4", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260075405
