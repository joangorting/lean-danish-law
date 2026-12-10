import DkLaw.Basic

namespace DkLaw.D.A20180114229
open DkLaw

def law : Law :=
  ⟨"A20180114229", "/eli/lta/2018/1142", "LBKH",
   "Bekendtgørelse af deltidsloven", "Deltidsloven",
   (.node (.node (.node .leaf "1" ⟨"active", 3, [3]⟩ .leaf) "2" ⟨"repealed", 0, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node .leaf "4 a" ⟨"active", 6, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 1", "5", 0⟩, ⟨"§ 1, stk. 1", "8", 2⟩, ⟨"§ 1, stk. 1", "9", 0⟩, ⟨"§ 4 a, stk. 4", "4 a", 3⟩, ⟨"§ 4 a, stk. 5", "4", 1⟩, ⟨"§ 4 a, stk. 5", "4", 5⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 1", "§ 2", "repealed_para"⟩, ⟨"§ 1, stk. 1", "§ 8", "missing_para"⟩, ⟨"§ 1, stk. 1", "§ 9", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20180114229
