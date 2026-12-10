import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240006429

namespace DkLaw.C.B20150171105
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20240006429", "29", 2⟩, ⟨"Indledning (hjemmel)", "A20240006429", "28", 3⟩, ⟨"Indledning (hjemmel)", "A20240006429", "28", 4⟩, ⟨"Indledning (hjemmel)", "A20240006429", "29", 1⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

end DkLaw.C.B20150171105
