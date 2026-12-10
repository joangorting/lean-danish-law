import DkLaw.Basic

namespace DkLaw.D.B20260053905
open DkLaw

def law : Law :=
  ⟨"B20260053905", "/eli/lta/2026/539", "BEKH",
   "Bekendtgørelse om tilskud til selvstændigt erhvervsdrivende med nedsat arbejdsevne og ansættelse som lønmodtager i fleksjob i en ægtefælles virksomhed", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 7, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 5, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 9, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 4", "2", 2⟩, ⟨"§ 2, stk. 5", "2", 6⟩, ⟨"§ 2, stk. 5", "2", 8⟩, ⟨"§ 2, stk. 5", "2", 9⟩, ⟨"§ 2, stk. 6", "2", 3⟩, ⟨"§ 2, stk. 8", "2", 6⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "1", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 6, stk. 2", "4", 2⟩, ⟨"§ 6, stk. 2", "4", 3⟩, ⟨"§ 6, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 4", "16", 2⟩, ⟨"§ 8, stk. 4", "8", 1⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "10", 3⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 1", "13", 0⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 11, stk. 7", "11", 6⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 1", "9", 1⟩, ⟨"§ 13, stk. 1", "9", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 2", "8", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260053905
