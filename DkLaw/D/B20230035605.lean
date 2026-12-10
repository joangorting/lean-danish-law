import DkLaw.Basic

namespace DkLaw.D.B20230035605
open DkLaw

def law : Law :=
  ⟨"B20230035605", "/eli/lta/2023/356", "BEKH",
   "Bekendtgørelse om tilskud til modernisering af slagtesvinestalde", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 7, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 6, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 7, []⟩ .leaf) "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 7, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 3", "14", 2⟩, ⟨"§ 5, stk. 4", "14", 2⟩, ⟨"§ 7", "1", 2⟩, ⟨"§ 8, stk. 1", "8", 3⟩, ⟨"§ 8, stk. 1", "8", 4⟩, ⟨"§ 8, stk. 1", "8", 5⟩, ⟨"§ 8, stk. 1", "8", 6⟩, ⟨"§ 8, stk. 1", "8", 2⟩, ⟨"§ 8, stk. 2", "1", 1⟩, ⟨"§ 8, stk. 3", "1", 1⟩, ⟨"§ 9", "1", 1⟩, ⟨"§ 9", "10", 0⟩, ⟨"§ 9", "2", 2⟩, ⟨"§ 10", "12", 2⟩, ⟨"§ 10", "15", 2⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 11, stk. 7", "1", 0⟩, ⟨"§ 12, stk. 1", "6", 4⟩, ⟨"§ 12, stk. 1", "15", 4⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 3", "12", 1⟩, ⟨"§ 13, stk. 5", "8", 0⟩, ⟨"§ 14, stk. 1", "2", 0⟩, ⟨"§ 15, stk. 2", "5", 1⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 17", "9", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "19", 0⟩, ⟨"§ 18, stk. 1", "21", 0⟩, ⟨"§ 19, stk. 1", "10", 0⟩, ⟨"§ 20, stk. 1", "10", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 1", "10", 0⟩, ⟨"§ 21, stk. 3", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230035605
