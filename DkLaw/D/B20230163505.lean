import DkLaw.Basic

namespace DkLaw.D.B20230163505
open DkLaw

def law : Law :=
  ⟨"B20230163505", "/eli/lta/2023/1635", "BEKH",
   "Bekendtgørelse for Grønland om fodervirksomheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 1, stk. 3", "25", 0⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 6, stk. 3", "4", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 12, stk. 1", "10", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18", "7", 0⟩, ⟨"§ 18", "9", 0⟩, ⟨"§ 19, stk. 2", "10", 2⟩, ⟨"§ 19, stk. 2", "11", 0⟩, ⟨"§ 19, stk. 2", "12", 0⟩, ⟨"§ 20", "7", 0⟩, ⟨"§ 20", "9", 0⟩, ⟨"§ 21, stk. 1", "7", 1⟩, ⟨"§ 21, stk. 2", "8", 0⟩, ⟨"§ 21, stk. 2", "9", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 2⟩, ⟨"§ 23", "7", 1⟩, ⟨"§ 24, stk. 2", "25", 0⟩, ⟨"§ 26, stk. 1", "3", 0⟩, ⟨"§ 26, stk. 1", "5", 0⟩, ⟨"§ 26, stk. 1", "6", 1⟩, ⟨"§ 26, stk. 1", "6", 3⟩, ⟨"§ 26, stk. 1", "7", 0⟩, ⟨"§ 26, stk. 1", "14", 0⟩, ⟨"§ 26, stk. 1", "18", 0⟩, ⟨"§ 26, stk. 1", "22", 0⟩, ⟨"§ 26, stk. 1", "23", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230163505
