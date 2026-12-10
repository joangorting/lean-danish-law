import DkLaw.Basic

namespace DkLaw.D.B20240069505
open DkLaw

def law : Law :=
  ⟨"B20240069505", "/eli/lta/2024/695", "BEKH",
   "Bekendtgørelse om frisættelse af eldata", "Eldatafrisættelsesbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 8, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7", "6", 0⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 10, stk. 2", "8", 1⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "8", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 1", "10", 2⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14, stk. 1", "14", 3⟩, ⟨"§ 14, stk. 1", "14", 5⟩, ⟨"§ 14, stk. 3", "10", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 14, stk. 5", "10", 0⟩, ⟨"§ 15, stk. 1", "11", 0⟩, ⟨"§ 15, stk. 1", "14", 5⟩, ⟨"§ 15, stk. 1", "14", 6⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "9", 0⟩, ⟨"§ 15, stk. 2", "8", 1⟩, ⟨"§ 15, stk. 2", "10", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 18, stk. 1", "4", 0⟩, ⟨"§ 18, stk. 1", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240069505
