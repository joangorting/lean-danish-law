import DkLaw.Basic

namespace DkLaw.D.B20230031305
open DkLaw

def law : Law :=
  ⟨"B20230031305", "/eli/lta/2023/313", "BEKH",
   "Bekendtgørelse om standardvedtægt for institutioner for forberedende grunduddannelse", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "3", 0⟩, ⟨"§ 3, stk. 1", "6", 2⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 2", "13", 2⟩, ⟨"§ 3, stk. 2", "13", 3⟩, ⟨"§ 3, stk. 2", "17", 0⟩, ⟨"§ 6", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 6, stk. 2", "stk_out_of_range"⟩, ⟨"§ 3, stk. 2", "§ 13", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 13", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 17", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230031305
