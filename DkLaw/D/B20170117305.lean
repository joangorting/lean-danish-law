import DkLaw.Basic

namespace DkLaw.D.B20170117305
open DkLaw

def law : Law :=
  ⟨"B20170117305", "/eli/lta/2017/1173", "BEKH",
   "Bekendtgørelse om udstederes oplysningsforpligtelser", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 8, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 5", "24", 0⟩, ⟨"§ 4, stk. 1", "23", 1⟩, ⟨"§ 4, stk. 1", "24", 1⟩, ⟨"§ 4, stk. 1", "32", 0⟩, ⟨"§ 4, stk. 1", "33", 0⟩, ⟨"§ 5, stk. 2", "21", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 1", "21", 1⟩, ⟨"§ 6, stk. 1", "4", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 8", "21", 1⟩, ⟨"§ 9, stk. 1", "3", 1⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 5", "§ 24", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 23", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 24", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 32", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 33", "missing_para"⟩, ⟨"§ 5, stk. 2", "§ 21", "missing_para"⟩, ⟨"§ 6, stk. 1", "§ 21", "missing_para"⟩, ⟨"§ 8", "§ 21", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170117305
