import DkLaw.Basic

namespace DkLaw.D.B20240049105
open DkLaw

def law : Law :=
  ⟨"B20240049105", "/eli/lta/2024/491", "BEKH",
   "Bekendtgørelse om kvalitetsledelsessystemer for autoriserede nedrivningsvirksomheder og registrering af kontrolorganer på nedrivningsområdet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 3, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 2, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)) "23" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 2, []⟩ .leaf) "26" ⟨"active", 1, []⟩ (.node .leaf "27" ⟨"active", 5, []⟩ .leaf)))) "28" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "30" ⟨"active", 4, []⟩ (.node .leaf "31" ⟨"active", 1, []⟩ .leaf)) "32" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "33" ⟨"active", 4, []⟩ .leaf) "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 1, []⟩ (.node .leaf "36" ⟨"active", 1, []⟩ .leaf))) "37" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "38" ⟨"active", 2, []⟩ .leaf) "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "40" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5", "17", 2⟩, ⟨"§ 5", "18", 0⟩, ⟨"§ 6, stk. 1", "16", 0⟩, ⟨"§ 6, stk. 1", "18", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "10", 0⟩, ⟨"§ 13", "7", 1⟩, ⟨"§ 13", "8", 1⟩, ⟨"§ 13", "10", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 15", "7", 0⟩, ⟨"§ 15", "8", 0⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 2", "8", 0⟩, ⟨"§ 16, stk. 2", "10", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17, stk. 1", "7", 0⟩, ⟨"§ 17, stk. 1", "8", 0⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 3", "27", 0⟩, ⟨"§ 19, stk. 3", "26", 0⟩, ⟨"§ 25, stk. 2", "27", 0⟩, ⟨"§ 26", "21", 1⟩, ⟨"§ 27, stk. 2", "21", 1⟩, ⟨"§ 28, stk. 2", "28", 1⟩, ⟨"§ 30, stk. 3", "30", 2⟩, ⟨"§ 32, stk. 1", "30", 0⟩, ⟨"§ 33, stk. 1", "32", 0⟩, ⟨"§ 33, stk. 4", "33", 3⟩, ⟨"§ 34, stk. 1", "21", 0⟩, ⟨"§ 34, stk. 2", "26", 0⟩, ⟨"§ 35", "28", 0⟩, ⟨"§ 37", "36", 0⟩, ⟨"§ 38, stk. 2", "14", 0⟩, ⟨"§ 40, stk. 2", "30", 1⟩, ⟨"§ 40, stk. 2", "30", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240049105
