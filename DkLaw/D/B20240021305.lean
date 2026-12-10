import DkLaw.Basic

namespace DkLaw.D.B20240021305
open DkLaw

def law : Law :=
  ⟨"B20240021305", "/eli/lta/2024/213", "BEKH",
   "Bekendtgørelse om statsrefusion af kommuners udgifter til køb af refusionsgodkendte forestillinger af børneteater og opsøgende scenekunst", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 8, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "2" ⟨"active", 1, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 4", "6", 0⟩, ⟨"§ 6, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "5", 2⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 8", "10", 2⟩, ⟨"§ 8", "10", 3⟩, ⟨"§ 9", "21", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 3", "7", 0⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 6", "7", 0⟩, ⟨"§ 10, stk. 6", "10", 3⟩, ⟨"§ 11", "3", 0⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 11", "10", 6⟩, ⟨"§ 12, stk. 2", "21", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "21", 0⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "12", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9", "§ 21", "missing_para"⟩, ⟨"§ 12, stk. 2", "§ 21", "missing_para"⟩, ⟨"§ 12, stk. 4", "§ 21", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240021305
