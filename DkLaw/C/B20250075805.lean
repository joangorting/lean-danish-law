import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20250125429
import DkLaw.D.A20260064129

namespace DkLaw.C.B20250075805
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240165130", "10", 0⟩, ⟨"§ 2, stk. 1", "A20240165130", "14", 0⟩, ⟨"§ 2, stk. 1", "A20240165130", "33", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250125429", "32", 6⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 2, stk. 3", "A20260064129", "83", 0⟩, ⟨"§ 2, stk. 3", "A20260064129", "83 a", 0⟩, ⟨"§ 2, stk. 3", "A20260064129", "86", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20250075805
