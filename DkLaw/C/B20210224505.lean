import DkLaw.Basic
import DkLaw.D.A20250099429
import DkLaw.D.B20250167105

namespace DkLaw.C.B20210224505
open DkLaw

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 23, stk. 1", "A20250099429", "58", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20250099429", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20250099429", "56", 1⟩, ⟨"Indledning (hjemmel)", "A20250099429", "58", 8⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

def extRefs_B20250167105_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "B20250167105", "11", 0⟩, ⟨"§ 9, stk. 1", "B20250167105", "13", 0⟩]
def expectedExtFaults_B20250167105_0 : List ParaFault := []
theorem ext_verified_B20250167105_0 : checkExtParaRefsTo DkLaw.D.B20250167105.law extRefs_B20250167105_0 = expectedExtFaults_B20250167105_0 := by decide +kernel

end DkLaw.C.B20210224505
