import DkLaw.Basic

namespace DkLaw.D.A20210115730
open DkLaw

def law : Law :=
  ⟨"A20210115730", "/eli/lta/2021/1157", "LOVH",
   "Lov om anlæg af Lynetteholm", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node .leaf "23" ⟨"active", 3, []⟩ .leaf)) "24" ⟨"active", 2, []⟩ (.node (.node .leaf "25" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 5, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 1, stk. 6", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 5", "4", 2⟩, ⟨"§ 4, stk. 6", "4", 1⟩, ⟨"§ 4, stk. 6", "4", 3⟩, ⟨"§ 4, stk. 6", "4", 2⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 2⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "1", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 2", "8", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 6", "9", 1⟩, ⟨"§ 9, stk. 6", "9", 2⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 1", "1", 0⟩, ⟨"§ 15", "10", 2⟩, ⟨"§ 15", "13", 1⟩, ⟨"§ 15", "14", 1⟩, ⟨"§ 17, stk. 1", "1", 0⟩, ⟨"§ 17, stk. 2", "1", 1⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 1", "1", 0⟩, ⟨"§ 22, stk. 1", "3", 0⟩, ⟨"§ 22, stk. 2", "4", 0⟩, ⟨"§ 22, stk. 3", "1", 0⟩, ⟨"§ 22, stk. 3", "5", 1⟩, ⟨"§ 23, stk. 1", "4", 1⟩, ⟨"§ 23, stk. 1", "22", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210115730
