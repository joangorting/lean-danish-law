import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029

namespace DkLaw.C.B20260105805
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240165130", "7", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "9", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "11", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "13", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "16", 0⟩, ⟨"§ 1, stk. 1", "A20240165130", "17", 0⟩, ⟨"§ 5", "A20240165130", "7", 0⟩, ⟨"§ 5", "A20240165130", "9", 0⟩, ⟨"§ 5", "A20240165130", "11", 0⟩, ⟨"§ 5", "A20240165130", "13", 0⟩, ⟨"§ 5", "A20240165130", "16", 0⟩, ⟨"§ 5", "A20240165130", "17", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260064129", "83", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "83 a", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "84", 0⟩, ⟨"§ 1, stk. 1", "A20260064129", "86", 0⟩, ⟨"§ 5", "A20260064129", "83", 0⟩, ⟨"§ 5", "A20260064129", "83 a", 0⟩, ⟨"§ 5", "A20260064129", "84", 0⟩, ⟨"§ 5", "A20260064129", "86", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260068029", "9", 0⟩, ⟨"§ 1, stk. 2", "A20260068029", "9 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260068029", "82 a", 4⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20260105805
