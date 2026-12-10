import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20260068029

namespace DkLaw.C.A20240165330
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 2", "A20240165130", "27", 2⟩, ⟨"§ 2", "A20240165130", "27", 3⟩, ⟨"§ 2", "A20240165130", "47", 0⟩, ⟨"§ 2", "A20240165130", "10", 0⟩, ⟨"§ 7, stk. 1", "A20240165130", "2", 0⟩, ⟨"§ 7, stk. 3", "A20240165130", "9", 2⟩, ⟨"§ 7, stk. 3", "A20240165130", "1", 2⟩, ⟨"§ 7, stk. 3", "A20240165130", "11", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 12", "A20260068029", "9", 0⟩, ⟨"§ 12", "A20260068029", "9 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.A20240165330
