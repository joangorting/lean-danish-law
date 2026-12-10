import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20240165130
import DkLaw.D.A20240165230
import DkLaw.D.A20260064129

namespace DkLaw.C.B20260011105
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "1", 3⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240165130", "40", 0⟩, ⟨"§ 10, stk. 2", "A20240165130", "40", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20240165230_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240165230", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20240165230", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20240165230", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20240165230", "8", 0⟩]
def expectedExtFaults_A20240165230_0 : List ParaFault := []
theorem ext_verified_A20240165230_0 : checkExtParaRefsTo DkLaw.D.A20240165230.law extRefs_A20240165230_0 = expectedExtFaults_A20240165230_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260064129", "174", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20260011105
