import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240046029
import DkLaw.D.A20240124329

namespace DkLaw.C.B20080088005
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20210128429", "8 c", 0⟩, ⟨"§ 7, stk. 1", "A20210128429", "6 a", 0⟩, ⟨"§ 7, stk. 1", "A20210128429", "7", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20210128429 § 6 a", "repealed_para"⟩]
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240046029", "48", 4⟩, ⟨"Indledning (hjemmel)", "A20240046029", "52", 1⟩, ⟨"Indledning (hjemmel)", "A20240046029", "54", 0⟩, ⟨"Indledning (hjemmel)", "A20240046029", "55 a", 0⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20240124329", "16", 1⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

end DkLaw.C.B20080088005
