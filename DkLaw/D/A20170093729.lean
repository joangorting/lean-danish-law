import DkLaw.Basic

namespace DkLaw.D.A20170093729
open DkLaw

def law : Law :=
  ⟨"A20170093729", "/eli/lta/2017/937", "LBKH",
   "Bekendtgørelse af lov om pensioner efter tidligere love om vederlag og pension m.v. for ministre", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3", "2", 0⟩, ⟨"§ 4", "62", 2⟩, ⟨"§ 4", "67", 2⟩, ⟨"§ 4", "68", 0⟩, ⟨"§ 5, stk. 1", "68", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 7", "4", 0⟩, ⟨"§ 7", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4", "§ 62", "missing_para"⟩, ⟨"§ 4", "§ 67", "missing_para"⟩, ⟨"§ 4", "§ 68", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 68", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170093729
