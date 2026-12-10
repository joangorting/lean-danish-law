import DkLaw.Basic
import DkLaw.D.A20240165130
import DkLaw.D.A20250033129
import DkLaw.D.A20260020729
import DkLaw.D.A20260064129

namespace DkLaw.C.A20240165230
open DkLaw

def extRefs_A20240165130_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240165130", "47", 0⟩, ⟨"§ 7, stk. 1", "A20240165130", "47", 0⟩, ⟨"§ 7, stk. 2", "A20240165130", "47", 0⟩, ⟨"§ 12", "A20240165130", "47", 0⟩]
def expectedExtFaults_A20240165130_0 : List ParaFault := []
theorem ext_verified_A20240165130_0 : checkExtParaRefsTo DkLaw.D.A20240165130.law extRefs_A20240165130_0 = expectedExtFaults_A20240165130_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250033129", "140", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260020729", "5", 2⟩, ⟨"§ 1, stk. 2", "A20260020729", "54", 1⟩, ⟨"§ 1, stk. 2", "A20260020729", "57", 1⟩, ⟨"§ 7, stk. 1", "A20260020729", "5", 2⟩, ⟨"§ 7, stk. 2", "A20260020729", "5", 7⟩, ⟨"§ 12", "A20260020729", "5", 2⟩, ⟨"§ 13, stk. 3", "A20260020729", "5", 2⟩, ⟨"§ 13, stk. 4", "A20260020729", "5", 2⟩, ⟨"§ 13, stk. 4", "A20260020729", "5", 7⟩, ⟨"§ 13, stk. 5", "A20260020729", "5", 2⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20260064129", "192", 0⟩, ⟨"§ 13, stk. 4", "A20260064129", "192", 0⟩, ⟨"§ 13, stk. 5", "A20260064129", "192", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 13, stk. 3", "A20260064129 § 192", "repealed_para"⟩, ⟨"§ 13, stk. 4", "A20260064129 § 192", "repealed_para"⟩, ⟨"§ 13, stk. 5", "A20260064129 § 192", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.A20240165230
