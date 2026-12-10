import DkLaw.Basic

namespace DkLaw.D.B20100044805
open DkLaw

def law : Law :=
  ⟨"B20100044805", "/eli/lta/2010/448", "BEKH",
   "Bekendtgørelse om beskikkelse af advokat til uledsagede mindreårige asylansøgere", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 4, stk. 2", "53 b", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 7", "1", 1⟩, ⟨"§ 7", "4", 1⟩, ⟨"§ 8, stk. 2", "4", 0⟩, ⟨"§ 8, stk. 2", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 2", "§ 53 b", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100044805
