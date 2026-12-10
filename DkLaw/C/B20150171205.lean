import DkLaw.Basic
import DkLaw.D.A20240006429
import DkLaw.D.B20150171105

namespace DkLaw.C.B20150171205
open DkLaw

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006429", "28", 3⟩, ⟨"Indledning (hjemmel)", "A20240006429", "28", 4⟩, ⟨"Indledning (hjemmel)", "A20240006429", "29", 1⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

def extRefs_B20150171105_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "B20150171105", "3", 0⟩]
def expectedExtFaults_B20150171105_0 : List ParaFault := []
theorem ext_verified_B20150171105_0 : checkExtParaRefsTo DkLaw.D.B20150171105.law extRefs_B20150171105_0 = expectedExtFaults_B20150171105_0 := by decide +kernel

end DkLaw.C.B20150171205
