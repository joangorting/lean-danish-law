import DkLaw.Basic
import DkLaw.D.A20150123729
import DkLaw.D.A20250129829
import DkLaw.D.A20260043229

namespace DkLaw.C.A20220118429
open DkLaw

def extRefs_A20150123729_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20150123729", "39", 0⟩, ⟨"§ 8, stk. 3", "A20150123729", "57", 0⟩, ⟨"§ 8, stk. 3", "A20150123729", "58", 0⟩]
def expectedExtFaults_A20150123729_0 : List ParaFault := []
theorem ext_verified_A20150123729_0 : checkExtParaRefsTo DkLaw.D.A20150123729.law extRefs_A20150123729_0 = expectedExtFaults_A20150123729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 31, stk. 6", "A20250129829", "895", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 24, stk. 4", "A20260043229", "60", 3⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := [⟨"§ 24, stk. 4", "A20260043229 § 60", "repealed_para"⟩]
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.A20220118429
