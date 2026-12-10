import DkLaw.Basic

namespace DkLaw.D.B20230052705
open DkLaw

def law : Law :=
  ⟨"B20230052705", "/eli/lta/2023/527", "BEKH",
   "Bekendtgørelse om psykisk arbejdsmiljø på luftfartsområdet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 2, []⟩ .leaf)) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)))) "25" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "30" ⟨"active", 2, []⟩ .leaf) "31" ⟨"active", 2, []⟩ (.node .leaf "32" ⟨"active", 1, []⟩ .leaf))) "33" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "1", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 23, stk. 2", "23", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 33, stk. 1", "4", 0⟩, ⟨"§ 33, stk. 1", "7", 0⟩, ⟨"§ 33, stk. 1", "12", 0⟩, ⟨"§ 33, stk. 1", "15", 0⟩, ⟨"§ 33, stk. 1", "18", 0⟩, ⟨"§ 33, stk. 1", "21", 0⟩, ⟨"§ 33, stk. 1", "25", 0⟩, ⟨"§ 33, stk. 1", "27", 0⟩, ⟨"§ 33, stk. 1", "30", 0⟩, ⟨"§ 33, stk. 2", "4", 0⟩, ⟨"§ 33, stk. 2", "10", 0⟩, ⟨"§ 33, stk. 2", "12", 0⟩, ⟨"§ 33, stk. 2", "15", 0⟩, ⟨"§ 33, stk. 2", "18", 0⟩, ⟨"§ 33, stk. 2", "25", 0⟩, ⟨"§ 33, stk. 2", "27", 0⟩, ⟨"§ 33, stk. 2", "30", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230052705
