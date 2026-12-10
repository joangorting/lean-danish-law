import DkLaw.Basic

namespace DkLaw.D.B20210213605
open DkLaw

def law : Law :=
  ⟨"B20210213605", "/eli/lta/2021/2136", "BEKH",
   "Bekendtgørelse om pristillæg til elektricitet fremstillet på forsøgsvindmøller på land inden for de to nationale testcentre", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 6, []⟩ (.node .leaf "5" ⟨"active", 6, []⟩ .leaf)) "6" ⟨"active", 6, []⟩ (.node (.node .leaf "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 6, []⟩ (.node .leaf "9" ⟨"active", 9, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "12", 2⟩, ⟨"§ 3, stk. 1", "14", 0⟩, ⟨"§ 3, stk. 1", "9", 8⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 1", "15", 0⟩, ⟨"§ 4, stk. 3", "4", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 5, stk. 1", "15", 0⟩, ⟨"§ 5, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "10", 0⟩, ⟨"§ 6, stk. 1", "15", 0⟩, ⟨"§ 6, stk. 3", "6", 0⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "10", 0⟩, ⟨"§ 7, stk. 1", "15", 0⟩, ⟨"§ 7, stk. 3", "7", 0⟩, ⟨"§ 8, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 1", "15", 0⟩, ⟨"§ 8, stk. 3", "8", 0⟩, ⟨"§ 9, stk. 8", "3", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 2", "4", 0⟩, ⟨"§ 11, stk. 3", "4", 0⟩, ⟨"§ 12, stk. 1", "3", 0⟩, ⟨"§ 13, stk. 4", "2", 0⟩, ⟨"§ 13, stk. 4", "3", 0⟩, ⟨"§ 13, stk. 4", "9", 8⟩, ⟨"§ 13, stk. 5", "9", 8⟩, ⟨"§ 15, stk. 1", "4", 0⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "10", 0⟩, ⟨"§ 15, stk. 1", "14", 0⟩, ⟨"§ 15, stk. 2", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210213605
