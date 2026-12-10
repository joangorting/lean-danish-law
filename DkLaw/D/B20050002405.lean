import DkLaw.Basic

namespace DkLaw.D.B20050002405
open DkLaw

def law : Law :=
  ⟨"B20050002405", "/eli/lta/2005/24", "BEKH",
   "Bekendtgørelse om mulighed for at anvende internationale regnskabsstandarder (IFRS) før 1. januar 2005 for virksomheder omfattet af årsregnskabsloven", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20050002405
