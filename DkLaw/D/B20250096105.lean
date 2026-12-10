import DkLaw.Basic

namespace DkLaw.D.B20250096105
open DkLaw

def law : Law :=
  ⟨"B20250096105", "/eli/lta/2025/961", "BEKH",
   "Bekendtgørelse om behandling af værgemåls- og værgesager samt om faste værger og værgens vederlag m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "16" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 4, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "24" ⟨"active", 2, []⟩ (.node .leaf "25" ⟨"active", 4, []⟩ .leaf)) "26" ⟨"active", 3, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 4, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 7, stk. 2", "2", 0⟩, ⟨"§ 7, stk. 2", "6", 0⟩, ⟨"§ 7, stk. 3", "2", 0⟩, ⟨"§ 7, stk. 3", "3", 0⟩, ⟨"§ 7, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 3", "4", 0⟩, ⟨"§ 7, stk. 3", "5", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 15, stk. 1", "13", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 1⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 4", "18", 1⟩, ⟨"§ 18, stk. 4", "18", 2⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 2⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 1⟩, ⟨"§ 20, stk. 4", "20", 3⟩, ⟨"§ 21", "16", 0⟩, ⟨"§ 21", "20", 0⟩, ⟨"§ 23, stk. 4", "23", 3⟩, ⟨"§ 24, stk. 1", "16", 1⟩, ⟨"§ 24, stk. 1", "17", 1⟩, ⟨"§ 24, stk. 1", "18", 1⟩, ⟨"§ 24, stk. 1", "19", 1⟩, ⟨"§ 24, stk. 1", "20", 1⟩, ⟨"§ 24, stk. 1", "20", 3⟩, ⟨"§ 24, stk. 1", "23", 2⟩, ⟨"§ 24, stk. 1", "23", 3⟩, ⟨"§ 24, stk. 1", "25", 0⟩, ⟨"§ 24, stk. 2", "23", 2⟩, ⟨"§ 26, stk. 1", "25", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 26, stk. 3", "26", 1⟩, ⟨"§ 28, stk. 3", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250096105
