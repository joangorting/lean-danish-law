import DkLaw.Basic

namespace DkLaw.D.B20220086805
open DkLaw

def law : Law :=
  ⟨"B20220086805", "/eli/lta/2022/868", "BEKH",
   "Bekendtgørelse om forretningsorden for Naturskaderådet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf)) "20" ⟨"active", 6, []⟩ (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)))) "24" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 5, []⟩ (.node .leaf "27" ⟨"active", 4, []⟩ .leaf)) "28" ⟨"active", 4, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "30" ⟨"active", 1, []⟩ .leaf))) "31" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "32" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 8, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 1", "15", 0⟩, ⟨"§ 7, stk. 1", "17", 0⟩, ⟨"§ 7, stk. 1", "22", 0⟩, ⟨"§ 7, stk. 1", "31", 0⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 22, stk. 1", "22", 2⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 4", "22", 2⟩, ⟨"§ 22, stk. 5", "22", 2⟩, ⟨"§ 22, stk. 6", "22", 2⟩, ⟨"§ 23, stk. 1", "20", 2⟩, ⟨"§ 26, stk. 3", "26", 2⟩, ⟨"§ 26, stk. 3", "26", 3⟩, ⟨"§ 27, stk. 2", "5", 2⟩, ⟨"§ 27, stk. 4", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220086805
