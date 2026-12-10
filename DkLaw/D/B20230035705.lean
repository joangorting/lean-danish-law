import DkLaw.Basic

namespace DkLaw.D.B20230035705
open DkLaw

def law : Law :=
  ⟨"B20230035705", "/eli/lta/2023/357", "BEKH",
   "Bekendtgørelse om tilskud til investeringer på økologiske bedrifter 2022", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 5, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 4⟩, ⟨"§ 3, stk. 2", "1", 4⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 7, stk. 1", "1", 2⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 10, stk. 3", "9", 0⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 12", "1", 2⟩, ⟨"§ 12", "1", 4⟩, ⟨"§ 12", "13", 0⟩, ⟨"§ 12", "14", 0⟩, ⟨"§ 12", "3", 1⟩, ⟨"§ 13", "16", 1⟩, ⟨"§ 14, stk. 6", "14", 2⟩, ⟨"§ 16, stk. 2", "8", 0⟩, ⟨"§ 16, stk. 3", "12", 0⟩, ⟨"§ 16, stk. 3", "10", 3⟩, ⟨"§ 17", "13", 0⟩, ⟨"§ 19, stk. 1", "12", 0⟩, ⟨"§ 19, stk. 1", "13", 0⟩, ⟨"§ 19, stk. 1", "19", 2⟩, ⟨"§ 19, stk. 1", "19", 3⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 19, stk. 1", "14", 5⟩, ⟨"§ 19, stk. 1", "16", 2⟩, ⟨"§ 19, stk. 2", "13", 0⟩, ⟨"§ 19, stk. 3", "13", 0⟩, ⟨"§ 21, stk. 3", "14", 2⟩, ⟨"§ 21, stk. 4", "14", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230035705
