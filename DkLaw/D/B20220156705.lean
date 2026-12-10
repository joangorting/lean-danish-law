import DkLaw.Basic

namespace DkLaw.D.B20220156705
open DkLaw

def law : Law :=
  ⟨"B20220156705", "/eli/lta/2022/1567", "BEKH",
   "Bekendtgørelse om udførelse af opgaver i henhold til Europa-Parlamentets og Rådets forordning (EU) nr. 2019/1021 om persistente organiske miljøgifte", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "3", 1⟩, ⟨"§ 2, stk. 1", "3", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220156705
