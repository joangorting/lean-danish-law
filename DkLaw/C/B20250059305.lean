import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20250125429

namespace DkLaw.C.B20250059305
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20240165130", "40", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 1", "A20250125429", "32", 1⟩, ⟨"§ 8, stk. 1", "A20250125429", "32", 3⟩, ⟨"§ 10, stk. 1", "A20250125429", "32", 4⟩, ⟨"§ 11", "A20250125429", "32", 4⟩, ⟨"Indledning (hjemmel)", "A20250125429", "32", 5⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

end DkLaw.C.B20250059305
