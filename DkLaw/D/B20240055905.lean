import DkLaw.Basic

namespace DkLaw.D.B20240055905
open DkLaw

def law : Law :=
  ⟨"B20240055905", "/eli/lta/2024/559", "BEKH",
   "Bekendtgørelse om etableringsstøtte til unge landbrugere", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 6, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "5", 0⟩, ⟨"§ 2, stk. 1", "2", 6⟩, ⟨"§ 2, stk. 1", "2", 2⟩, ⟨"§ 2, stk. 1", "2", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "49", 0⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 2⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 2", "2", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 2", "2", 1⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 11, stk. 2", "8", 1⟩, ⟨"§ 11, stk. 2", "8", 2⟩, ⟨"§ 12, stk. 2", "5", 0⟩, ⟨"§ 12, stk. 3", "8", 1⟩, ⟨"§ 12, stk. 3", "8", 2⟩, ⟨"§ 12, stk. 3", "10", 1⟩, ⟨"§ 12, stk. 3", "10", 2⟩, ⟨"§ 12, stk. 4", "6", 0⟩, ⟨"§ 13", "12", 2⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "15", 2⟩, ⟨"§ 15, stk. 1", "12", 2⟩, ⟨"§ 15, stk. 2", "9", 0⟩, ⟨"§ 16", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 49", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240055905
