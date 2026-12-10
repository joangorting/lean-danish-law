import DkLaw.Basic

namespace DkLaw.D.B20220117805
open DkLaw

def law : Law :=
  ⟨"B20220117805", "/eli/lta/2022/1178", "BEKH",
   "Bekendtgørelse om ansøgningspuljen til bedre retssikkerhed og tillid på handicapområdet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)))) "27" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "30" ⟨"active", 3, []⟩ .leaf)) "31" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 2, []⟩ .leaf) "34" ⟨"active", 1, []⟩ (.node .leaf "35" ⟨"active", 3, []⟩ .leaf))) "36" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "37" ⟨"active", 5, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "15", 0⟩, ⟨"§ 8", "3", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 16, stk. 2", "31", 0⟩, ⟨"§ 30, stk. 2", "26", 0⟩, ⟨"§ 33, stk. 1", "31", 0⟩, ⟨"§ 34", "30", 0⟩, ⟨"§ 34", "32", 0⟩, ⟨"§ 34", "23", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220117805
