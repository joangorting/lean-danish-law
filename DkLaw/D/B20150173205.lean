import DkLaw.Basic

namespace DkLaw.D.B20150173205
open DkLaw

def law : Law :=
  ⟨"B20150173205", "/eli/lta/2015/1732", "BEKH",
   "Bekendtgørelse om støjregulering af forsvarets øvelsespladser og skyde- og øvelsesterræner", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 2", "6", 0⟩, ⟨"§ 4, stk. 4", "5 u", 1⟩, ⟨"§ 5, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 3", "5", 2⟩, ⟨"§ 8", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 4", "§ 5 u", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150173205
