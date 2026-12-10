import DkLaw.Basic

namespace DkLaw.D.B20260097305
open DkLaw

def law : Law :=
  ⟨"B20260097305", "/eli/lta/2026/973", "BEKH",
   "Bekendtgørelse om tilskud fra Grønt Program for omstilling af fiskeri og akvakultur", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 4, []⟩ .leaf)) "19" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 5, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "6", 0⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 5, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 2⟩, ⟨"§ 8, stk. 6", "8", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 19, stk. 1", "20", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 21", "18", 2⟩, ⟨"§ 21", "19", 2⟩, ⟨"§ 21", "20", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260097305
