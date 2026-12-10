import DkLaw.Basic

namespace DkLaw.D.B20160048305
open DkLaw

def law : Law :=
  ⟨"B20160048305", "/eli/lta/2016/483", "BEKH",
   "Bekendtgørelse om overførsel af kompetence fra Justitsministeriets departement til anklagemyndigheden i sager om udlevering og fuldbyrdelse af visse strafferetlige afgørelser m.v.", "",
   (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 3, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "14", 0⟩, ⟨"§ 2, stk. 1", "29 k", 1⟩, ⟨"§ 2, stk. 1", "29 z", 2⟩, ⟨"§ 2, stk. 1", "29 z", 4⟩, ⟨"§ 2, stk. 1", "29 z", 5⟩, ⟨"§ 2, stk. 1", "29", 0⟩, ⟨"§ 4, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 2", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 1", "§ 14", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 29 k", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 29 z", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 29 z", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 29 z", "missing_para"⟩, ⟨"§ 2, stk. 1", "§ 29", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160048305
