import DkLaw.Basic

namespace DkLaw.D.B20220086905
open DkLaw

def law : Law :=
  ⟨"B20220086905", "/eli/lta/2022/869", "BEKH",
   "Bekendtgørelse om erstatning for skader forårsaget af stormflod, oversvømmelse fra vandløb og søer og tørke", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 8, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 6, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 4, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 6, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 6", "19", 1⟩, ⟨"§ 7, stk. 6", "14", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 4", "14", 1⟩, ⟨"§ 11, stk. 6", "15", 1⟩, ⟨"§ 11, stk. 6", "15", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 13, stk. 6", "13", 1⟩, ⟨"§ 15, stk. 3", "12", 0⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 5", "19", 1⟩, ⟨"§ 19, stk. 5", "19", 4⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "3", 2⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220086905
