import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20240165130
import DkLaw.D.A20260020729
import DkLaw.D.A20260097029

namespace DkLaw.C.B20250085805
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20210128429", "7", 0⟩, ⟨"§ 19, stk. 3", "A20210128429", "8 a", 1⟩, ⟨"§ 19, stk. 3", "A20210128429", "8 a", 2⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20240165130", "47", 0⟩, ⟨"§ 13", "A20240165130", "47", 0⟩, ⟨"§ 21, stk. 2", "A20240165130", "33", 0⟩, ⟨"§ 26, stk. 1", "A20240165130", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20240165130", "47", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260020729", "5", 2⟩, ⟨"§ 4, stk. 1", "A20260020729", "58 a", 0⟩, ⟨"§ 4, stk. 2", "A20260020729", "58 a", 0⟩, ⟨"§ 4, stk. 2", "A20260020729", "54 a", 1⟩, ⟨"§ 7", "A20260020729", "54 a", 1⟩, ⟨"§ 8, stk. 3", "A20260020729", "58 a", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 19, stk. 7", "A20260097029", "49", 2⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20250085805
