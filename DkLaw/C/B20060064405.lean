import DkLaw.Basic
import DkLaw.D.A20220034130
import DkLaw.D.A20260020729
import DkLaw.D.A20260064129
import DkLaw.D.A20260068029

namespace DkLaw.C.B20060064405
open DkLaw

def extRefs_A20220034130_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20220034130", "47 a", 0⟩]
def expectedExtFaults_A20220034130_0 : List ParaFault := [⟨"§ 9, stk. 1", "A20220034130 § 47 a", "missing_para"⟩]
theorem ext_verified_A20220034130_0 : checkExtParaRefsTo DkLaw.D.A20220034130.law extRefs_A20220034130_0 = expectedExtFaults_A20220034130_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260020729", "110", 0⟩, ⟨"§ 8, stk. 3", "A20260020729", "185 b", 4⟩, ⟨"§ 8, stk. 4", "A20260020729", "185 b", 4⟩, ⟨"§ 8, stk. 5", "A20260020729", "45", 1⟩, ⟨"§ 9, stk. 4", "A20260020729", "143 l", 0⟩, ⟨"§ 9, stk. 4", "A20260020729", "185 b", 4⟩, ⟨"§ 9, stk. 5", "A20260020729", "185 b", 4⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 6", "A20260064129", "192", 0⟩, ⟨"§ 10, stk. 1", "A20260064129", "192", 0⟩, ⟨"§ 10, stk. 2", "A20260064129", "192", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 6", "A20260064129 § 192", "repealed_para"⟩, ⟨"§ 10, stk. 1", "A20260064129 § 192", "repealed_para"⟩, ⟨"§ 10, stk. 2", "A20260064129 § 192", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20260068029", "89", 6⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20060064405
