import DkLaw.Basic
import DkLaw.D.A20250122129
import DkLaw.D.A20260001329
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029
import DkLaw.D.A20260095329
import DkLaw.D.A20260097029

namespace DkLaw.C.A20240165130
open DkLaw

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 24, stk. 1", "A20250122129", "47", 0⟩, ⟨"§ 24, stk. 3", "A20250122129", "50", 1⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 35, stk. 3", "A20260001329", "16 a", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20260064129", "95", 0⟩, ⟨"§ 2, stk. 4", "A20260064129", "96", 0⟩, ⟨"§ 26", "A20260064129", "95", 0⟩, ⟨"§ 30, stk. 2", "A20260064129", "83", 0⟩, ⟨"§ 30, stk. 2", "A20260064129", "83 a", 0⟩, ⟨"§ 30, stk. 2", "A20260064129", "84", 0⟩, ⟨"§ 30, stk. 2", "A20260064129", "86", 1⟩, ⟨"§ 30, stk. 2", "A20260064129", "91", 3⟩, ⟨"§ 30, stk. 2", "A20260064129", "119", 0⟩, ⟨"§ 30, stk. 2", "A20260064129", "122", 0⟩, ⟨"§ 46, stk. 1", "A20260064129", "2 a", 0⟩, ⟨"§ 46, stk. 1", "A20260064129", "84", 0⟩, ⟨"§ 46, stk. 1", "A20260064129", "119", 0⟩, ⟨"§ 46, stk. 1", "A20260064129", "122", 0⟩, ⟨"§ 46, stk. 2", "A20260064129", "83", 0⟩, ⟨"§ 46, stk. 2", "A20260064129", "83 a", 0⟩, ⟨"§ 46, stk. 2", "A20260064129", "86", 1⟩, ⟨"§ 46, stk. 2", "A20260064129", "91", 3⟩, ⟨"§ 46, stk. 3", "A20260064129", "2", 5⟩, ⟨"§ 46, stk. 4", "A20260064129", "83", 0⟩, ⟨"§ 46, stk. 4", "A20260064129", "83 a", 0⟩, ⟨"§ 46, stk. 4", "A20260064129", "86", 1⟩, ⟨"§ 46, stk. 6", "A20260064129", "83", 0⟩, ⟨"§ 46, stk. 7", "A20260064129", "94", 0⟩, ⟨"§ 46, stk. 7", "A20260064129", "83", 0⟩, ⟨"§ 48, stk. 2", "A20260064129", "196", 2⟩, ⟨"§ 48, stk. 2", "A20260064129", "196", 3⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 30, stk. 2", "A20260064129 § 119", "missing_para"⟩, ⟨"§ 30, stk. 2", "A20260064129 § 122", "missing_para"⟩, ⟨"§ 46, stk. 1", "A20260064129 § 2 a", "repealed_para"⟩, ⟨"§ 46, stk. 1", "A20260064129 § 119", "missing_para"⟩, ⟨"§ 46, stk. 1", "A20260064129 § 122", "missing_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260068029", "9", 0⟩, ⟨"§ 2, stk. 3", "A20260068029", "9 b", 0⟩, ⟨"§ 31, stk. 1", "A20260068029", "9", 0⟩, ⟨"§ 31, stk. 1", "A20260068029", "9 b", 0⟩, ⟨"§ 31, stk. 2", "A20260068029", "9", 0⟩, ⟨"§ 31, stk. 2", "A20260068029", "9 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 43, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 43, stk. 1", "A20260095329", "8", 0⟩, ⟨"§ 43, stk. 1", "A20260095329", "9 b", 0⟩, ⟨"§ 43, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 43, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 43, stk. 1", "A20260095329", "9 c", 0⟩, ⟨"§ 43, stk. 1", "A20260095329", "9 e", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20240165130
