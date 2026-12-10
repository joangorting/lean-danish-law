import DkLaw.Basic
import DkLaw.D.A20260046529
import DkLaw.D.A20260054429

namespace DkLaw.C.B20210027805
open DkLaw

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260046529", "26 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "27 a", 0⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260054429", "90", 0⟩, ⟨"Indledning (hjemmel)", "A20260054429", "91 a", 0⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := []
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20210027805
