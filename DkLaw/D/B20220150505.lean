import DkLaw.Basic

namespace DkLaw.D.B20220150505
open DkLaw

def law : Law :=
  ⟨"B20220150505", "/eli/lta/2022/1505", "BEKH",
   "Bekendtgørelse om støtte til ophugning af fiskerfartøjer for torskefiskere i Østersøen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 4, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 7, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 6, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 5, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 7, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "2", 0⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 6", "6", 5⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 7", "6", 5⟩, ⟨"§ 7", "13", 0⟩, ⟨"§ 7", "14", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 13, stk. 1", "6", 5⟩, ⟨"§ 13, stk. 4", "19", 6⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 14", "6", 2⟩, ⟨"§ 16, stk. 3", "10", 0⟩, ⟨"§ 16, stk. 5", "10", 0⟩, ⟨"§ 16, stk. 7", "6", 5⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 21, stk. 1", "6", 0⟩, ⟨"§ 21, stk. 1", "8", 0⟩, ⟨"§ 21, stk. 1", "25", 2⟩, ⟨"§ 21, stk. 1", "25", 5⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22", "12", 1⟩, ⟨"§ 25, stk. 2", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220150505
