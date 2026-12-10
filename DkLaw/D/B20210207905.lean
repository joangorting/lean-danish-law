import DkLaw.Basic

namespace DkLaw.D.B20210207905
open DkLaw

def law : Law :=
  ⟨"B20210207905", "/eli/lta/2021/2079", "BEKH",
   "Bekendtgørelse om standardvilkår i godkendelse af listevirksomhed", "Standardvilkårsbekendtgørelsen",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 8, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "49", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 3", "§ 49", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210207905
