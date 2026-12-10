import DkLaw.Basic

namespace DkLaw.D.B20230031705
open DkLaw

def law : Law :=
  ⟨"B20230031705", "/eli/lta/2023/317", "BEKH",
   "Bekendtgørelse om tilskud til energiudsatte dagligvarebutikker i små byer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "3", 1⟩, ⟨"§ 5, stk. 5", "3", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 7, stk. 2", "4", 2⟩, ⟨"§ 7, stk. 2", "1", 2⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 10, stk. 1", "4", 3⟩, ⟨"§ 10, stk. 2", "1", 3⟩, ⟨"§ 10, stk. 3", "1", 3⟩, ⟨"§ 10, stk. 3", "7", 1⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230031705
