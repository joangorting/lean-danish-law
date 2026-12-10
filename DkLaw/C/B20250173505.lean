import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20260068029

namespace DkLaw.C.B20250173505
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240165130", "23", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "25", 0⟩, ⟨"§ 1, stk. 2", "A20240165130", "23", 0⟩, ⟨"§ 1, stk. 2", "A20240165130", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20240165130", "2", 5⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240165130 § 2, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260068029", "11", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20250173505
