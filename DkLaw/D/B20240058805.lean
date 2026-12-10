import DkLaw.Basic

namespace DkLaw.D.B20240058805
open DkLaw

def law : Law :=
  ⟨"B20240058805", "/eli/lta/2024/588", "BEKH",
   "Bekendtgørelse om udrykningskørsel m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 5, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 2, stk. 2", "1", 1⟩, ⟨"§ 2, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "2", 2⟩, ⟨"§ 3, stk. 3", "2", 3⟩, ⟨"§ 4", "3", 0⟩, ⟨"§ 9, stk. 1", "1", 1⟩, ⟨"§ 9, stk. 3", "8", 2⟩, ⟨"§ 9, stk. 4", "8", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "1", 1⟩, ⟨"§ 11, stk. 2", "14", 0⟩, ⟨"§ 11, stk. 2", "15", 1⟩, ⟨"§ 11, stk. 2", "15", 2⟩, ⟨"§ 11, stk. 2", "16", 1⟩, ⟨"§ 11, stk. 2", "52", 2⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "1", 1⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12", "2", 3⟩, ⟨"§ 12", "3", 1⟩, ⟨"§ 12", "5", 1⟩, ⟨"§ 12", "5", 2⟩, ⟨"§ 12", "5", 3⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 1", "3", 1⟩, ⟨"§ 13, stk. 1", "7", 1⟩, ⟨"§ 13, stk. 1", "8", 3⟩, ⟨"§ 13, stk. 1", "8", 4⟩, ⟨"§ 13, stk. 1", "8", 5⟩, ⟨"§ 13, stk. 1", "9", 3⟩, ⟨"§ 13, stk. 1", "11", 4⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 2", "§ 15", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 15", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 16", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 52", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240058805
