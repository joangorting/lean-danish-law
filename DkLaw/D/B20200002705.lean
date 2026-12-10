import DkLaw.Basic

namespace DkLaw.D.B20200002705
open DkLaw

def law : Law :=
  ⟨"B20200002705", "/eli/lta/2020/27", "BEKH",
   "Bekendtgørelse om videregående kunstneriske uddannelser på Uddannelses- og Forskningsministeriets område", "Uddannelsesbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "16 a" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf)) "17 a" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 3, []⟩ .leaf)) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "3 a" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "10", 3⟩, ⟨"§ 6, stk. 2", "13", 3⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 13, stk. 6", "13", 5⟩, ⟨"§ 15, stk. 2", "9", 0⟩, ⟨"§ 15, stk. 2", "8", 0⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 2", "4", 0⟩, ⟨"§ 15, stk. 2", "19", 0⟩, ⟨"§ 15, stk. 2", "5", 0⟩, ⟨"§ 15, stk. 2", "4", 5⟩, ⟨"§ 15, stk. 3", "12", 0⟩, ⟨"§ 15, stk. 3", "11", 0⟩, ⟨"§ 15, stk. 3", "13", 0⟩, ⟨"§ 15, stk. 3", "4", 0⟩, ⟨"§ 15, stk. 3", "13", 3⟩, ⟨"§ 15, stk. 3", "19", 0⟩, ⟨"§ 15, stk. 3", "5", 0⟩, ⟨"§ 15, stk. 3", "4", 5⟩, ⟨"§ 17, stk. 1", "17 a", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200002705
