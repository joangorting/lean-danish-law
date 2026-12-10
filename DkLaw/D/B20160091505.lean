import DkLaw.Basic

namespace DkLaw.D.B20160091505
open DkLaw

def law : Law :=
  ⟨"B20160091505", "/eli/lta/2016/915", "BEKH",
   "Bekendtgørelse om uddannelse af personer, der udfører boringer på land", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 8, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 3", "1", 1⟩, ⟨"§ 5", "1", 1⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 5", "4", 1⟩, ⟨"§ 6", "9", 0⟩, ⟨"§ 6", "12", 0⟩, ⟨"§ 7, stk. 2", "11", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "1", 2⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 10, stk. 1", "6", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "1", 1⟩, ⟨"§ 10, stk. 2", "1", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 3", "1", 2⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 4⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 11, stk. 7", "11", 6⟩, ⟨"§ 11, stk. 8", "11", 7⟩, ⟨"§ 12, stk. 1", "6", 0⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "10", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "10", 0⟩, ⟨"§ 13", "12", 2⟩, ⟨"§ 13", "6", 0⟩, ⟨"§ 13", "9", 0⟩, ⟨"§ 14, stk. 1", "11", 3⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 14, stk. 5", "14", 2⟩, ⟨"§ 15", "3", 0⟩, ⟨"§ 17", "4", 0⟩, ⟨"§ 21, stk. 1", "3", 1⟩, ⟨"§ 21, stk. 1", "4", 1⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "6", 0⟩, ⟨"§ 21, stk. 1", "9", 0⟩, ⟨"§ 22, stk. 3", "10", 0⟩, ⟨"§ 22, stk. 3", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160091505
