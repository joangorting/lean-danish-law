import DkLaw.Basic

namespace DkLaw.D.B20210144905
open DkLaw

def law : Law :=
  ⟨"B20210144905", "/eli/lta/2021/1449", "BEKH",
   "Bekendtgørelse om udskiftning eller nedlæggelse af visse fyringsanlæg til fast brændsel under 1 MW ved ejerskifte af fast ejendom", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 9, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "8", 0⟩, ⟨"§ 6, stk. 2", "4", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 7, stk. 1", "4", 1⟩, ⟨"§ 7, stk. 1", "8", 0⟩, ⟨"§ 7, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 6", "5", 0⟩, ⟨"§ 7, stk. 7", "7", 6⟩, ⟨"§ 7, stk. 9", "7", 4⟩, ⟨"§ 8, stk. 1", "4", 1⟩, ⟨"§ 8, stk. 1", "5", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 2", "7", 0⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 9", "7", 0⟩, ⟨"§ 14", "4", 1⟩, ⟨"§ 14", "5", 1⟩, ⟨"§ 14", "5", 2⟩, ⟨"§ 14", "5", 4⟩, ⟨"§ 14", "6", 1⟩, ⟨"§ 14", "6", 2⟩, ⟨"§ 14", "7", 1⟩, ⟨"§ 14", "7", 2⟩, ⟨"§ 14", "7", 6⟩, ⟨"§ 14", "7", 7⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210144905
