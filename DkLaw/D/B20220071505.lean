import DkLaw.Basic

namespace DkLaw.D.B20220071505
open DkLaw

def law : Law :=
  ⟨"B20220071505", "/eli/lta/2022/715", "BEKH",
   "Bekendtgørelse om reklame m.v. for medicinsk udstyr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 4, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 9, stk. 1", "11", 0⟩, ⟨"§ 9, stk. 1", "16", 0⟩, ⟨"§ 9, stk. 1", "17", 0⟩, ⟨"§ 11, stk. 1", "9", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 12", "9", 1⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 12", "11", 0⟩, ⟨"§ 13, stk. 1", "9", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 3", "14", 2⟩, ⟨"§ 15", "13", 1⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 15", "14", 2⟩, ⟨"§ 16, stk. 1", "19", 0⟩, ⟨"§ 16, stk. 1", "20", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 17, stk. 1", "9", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 2", "13", 1⟩, ⟨"§ 19", "9", 0⟩, ⟨"§ 19", "18", 0⟩, ⟨"§ 20", "9", 0⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 22, stk. 1", "2", 0⟩, ⟨"§ 22, stk. 1", "3", 0⟩, ⟨"§ 22, stk. 1", "4", 0⟩, ⟨"§ 22, stk. 1", "5", 0⟩, ⟨"§ 22, stk. 1", "6", 1⟩, ⟨"§ 22, stk. 1", "6", 2⟩, ⟨"§ 22, stk. 1", "9", 1⟩, ⟨"§ 22, stk. 1", "10", 0⟩, ⟨"§ 22, stk. 1", "11", 2⟩, ⟨"§ 22, stk. 1", "11", 3⟩, ⟨"§ 22, stk. 1", "12", 0⟩, ⟨"§ 22, stk. 1", "13", 2⟩, ⟨"§ 22, stk. 1", "13", 4⟩, ⟨"§ 22, stk. 1", "14", 1⟩, ⟨"§ 22, stk. 1", "14", 2⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "16", 0⟩, ⟨"§ 22, stk. 1", "17", 2⟩, ⟨"§ 22, stk. 1", "18", 0⟩, ⟨"§ 22, stk. 1", "21", 0⟩, ⟨"§ 22, stk. 1", "11", 1⟩, ⟨"§ 22, stk. 1", "13", 3⟩, ⟨"§ 22, stk. 1", "6", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220071505
