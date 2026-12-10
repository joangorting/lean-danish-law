import DkLaw.Basic

namespace DkLaw.D.B20230143605
open DkLaw

def law : Law :=
  ⟨"B20230143605", "/eli/lta/2023/1436", "BEKH",
   "Bekendtgørelse om søfarendes hviletid", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 7, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 9, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 7, []⟩ (.node (.node .leaf "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 3", "12", 0⟩, ⟨"§ 5, stk. 2", "6", 4⟩, ⟨"§ 5, stk. 2", "9", 0⟩, ⟨"§ 5, stk. 2", "10", 0⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 8, stk. 2", "6", 4⟩, ⟨"§ 9, stk. 2", "6", 4⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "5", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 11, stk. 3", "6", 4⟩, ⟨"§ 12, stk. 2", "6", 4⟩, ⟨"§ 12, stk. 6", "12", 5⟩, ⟨"§ 16, stk. 1", "5", 0⟩, ⟨"§ 16, stk. 1", "6", 3⟩, ⟨"§ 16, stk. 1", "6", 5⟩, ⟨"§ 16, stk. 1", "7", 1⟩, ⟨"§ 16, stk. 1", "7", 3⟩, ⟨"§ 16, stk. 1", "7", 4⟩, ⟨"§ 16, stk. 1", "7", 5⟩, ⟨"§ 16, stk. 1", "7", 7⟩, ⟨"§ 16, stk. 1", "8", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "10", 3⟩, ⟨"§ 16, stk. 1", "11", 1⟩, ⟨"§ 16, stk. 1", "11", 2⟩, ⟨"§ 16, stk. 1", "12", 1⟩, ⟨"§ 16, stk. 1", "12", 3⟩, ⟨"§ 16, stk. 1", "12", 4⟩, ⟨"§ 16, stk. 1", "12", 5⟩, ⟨"§ 16, stk. 1", "12", 6⟩, ⟨"§ 16, stk. 2", "12", 7⟩, ⟨"§ 16, stk. 3", "13", 0⟩, ⟨"§ 16, stk. 3", "15", 0⟩, ⟨"§ 16, stk. 4", "14", 2⟩, ⟨"§ 16, stk. 5", "16", 3⟩, ⟨"§ 16, stk. 5", "16", 4⟩, ⟨"§ 16, stk. 6", "16", 5⟩, ⟨"§ 16, stk. 9", "16", 8⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230143605
