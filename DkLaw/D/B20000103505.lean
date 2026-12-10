import DkLaw.Basic

namespace DkLaw.D.B20000103505
open DkLaw

def law : Law :=
  ⟨"B20000103505", "/eli/lta/2000/1035", "BEKH",
   "Bekendtgørelse om udbetaling fra kapitalforsikring eller opsparing i pensionsøjemed til supplerende finansiering af afholdelse af børnepasningsorlov", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 4", "2", 2⟩, ⟨"§ 5, stk. 3", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20000103505
