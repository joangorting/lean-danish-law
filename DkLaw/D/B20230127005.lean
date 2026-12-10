import DkLaw.Basic

namespace DkLaw.D.B20230127005
open DkLaw

def law : Law :=
  ⟨"B20230127005", "/eli/lta/2023/1270", "BEKH",
   "Bekendtgørelse om jordfordeling", "Jordfordelingsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 6, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 6, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 2, []⟩ .leaf)) "27" ⟨"active", 3, []⟩ (.node (.node .leaf "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 6, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 8, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 3⟩, ⟨"§ 4, stk. 1", "3", 4⟩, ⟨"§ 5", "1", 2⟩, ⟨"§ 7, stk. 1", "2", 3⟩, ⟨"§ 8, stk. 6", "8", 1⟩, ⟨"§ 8, stk. 6", "8", 2⟩, ⟨"§ 8, stk. 6", "8", 3⟩, ⟨"§ 8, stk. 6", "8", 4⟩, ⟨"§ 8, stk. 6", "8", 5⟩, ⟨"§ 9, stk. 2", "1", 2⟩, ⟨"§ 10, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 3", "10", 0⟩, ⟨"§ 25, stk. 2", "10", 0⟩, ⟨"§ 26, stk. 2", "26", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230127005
