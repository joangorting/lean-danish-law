import DkLaw.Basic

namespace DkLaw.D.A20170050829
open DkLaw

def law : Law :=
  ⟨"A20170050829", "/eli/lta/2017/508", "LBKH",
   "Bekendtgørelse af lov om pensioner efter tidligere tjenestemandslove m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "7" ⟨"repealed", 0, []⟩ .leaf) "8" ⟨"active", 4, []⟩ .leaf) "8 a" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 2, stk. 3", "8", 0⟩, ⟨"§ 2, stk. 5", "2", 3⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "52", 0⟩, ⟨"§ 4", "62", 2⟩, ⟨"§ 4", "67", 2⟩, ⟨"§ 4", "68", 0⟩, ⟨"§ 5", "58", 1⟩, ⟨"§ 5", "58", 3⟩, ⟨"§ 6, stk. 1", "68", 0⟩, ⟨"§ 8, stk. 1", "2", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 52", "missing_para"⟩, ⟨"§ 4", "§ 62", "missing_para"⟩, ⟨"§ 4", "§ 67", "missing_para"⟩, ⟨"§ 4", "§ 68", "missing_para"⟩, ⟨"§ 5", "§ 58", "missing_para"⟩, ⟨"§ 5", "§ 58", "missing_para"⟩, ⟨"§ 6, stk. 1", "§ 68", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170050829
