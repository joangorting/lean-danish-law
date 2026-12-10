import DkLaw.Basic
import DkLaw.D.A20250154129
import DkLaw.D.A20260020729
import DkLaw.D.A20260064129

namespace DkLaw.C.B20170041505
open DkLaw

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250154129", "14", 3⟩, ⟨"§ 2, stk. 1", "A20250154129", "5", 1⟩, ⟨"§ 3, stk. 1", "A20250154129", "5", 2⟩, ⟨"§ 3, stk. 1", "A20250154129", "5", 4⟩, ⟨"§ 4, stk. 1", "A20250154129", "5", 1⟩, ⟨"§ 5, stk. 1", "A20250154129", "5", 1⟩, ⟨"§ 6", "A20250154129", "5", 1⟩, ⟨"§ 7", "A20250154129", "5", 1⟩, ⟨"§ 8", "A20250154129", "5", 1⟩, ⟨"§ 9, stk. 1", "A20250154129", "5", 4⟩, ⟨"§ 10", "A20250154129", "5", 4⟩, ⟨"§ 11", "A20250154129", "5", 4⟩, ⟨"§ 12", "A20250154129", "5", 4⟩, ⟨"§ 13, stk. 1", "A20250154129", "5", 3⟩, ⟨"§ 14, stk. 1", "A20250154129", "5", 1⟩, ⟨"§ 15, stk. 1", "A20250154129", "5", 5⟩, ⟨"Indledning (hjemmel)", "A20250154129", "14", 1⟩, ⟨"Indledning (hjemmel)", "A20250154129", "39", 3⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 6", "A20260020729", "1", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 8", "A20260064129", "192", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := [⟨"§ 8", "A20260064129 § 192", "repealed_para"⟩]
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20170041505
