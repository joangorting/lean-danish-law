import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20260064129
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029

namespace DkLaw.C.B20250086205
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240165130", "47", 0⟩, ⟨"§ 29", "A20240165130", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20240165130", "48", 2⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260064129", "107", 0⟩, ⟨"§ 5, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 22, stk. 1", "A20260064129", "108", 0⟩, ⟨"§ 29", "A20260064129", "196", 3⟩, ⟨"Indledning (hjemmel)", "A20260064129", "196", 2⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20260064229", "43", 1⟩, ⟨"§ 29", "A20260064229", "214", 4⟩, ⟨"Indledning (hjemmel)", "A20260064229", "214", 3⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 17", "A20260068029", "85", 0⟩, ⟨"Indledning (hjemmel)", "A20260068029", "90", 2⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20250086205
