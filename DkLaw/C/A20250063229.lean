import DkLaw.Basic
import DkLaw.D.A20150057330
import DkLaw.D.A20250129829
import DkLaw.D.A20260028529

namespace DkLaw.C.A20250063229
open DkLaw

def extRefs_A20150057330_0 : List ExtParaRef := [⟨"§ 35, stk. 4", "A20150057330", "1", 1⟩]
def expectedExtFaults_A20150057330_0 : List ParaFault := []
theorem ext_verified_A20150057330_0 : checkExtParaRefsTo DkLaw.D.A20150057330.law extRefs_A20150057330_0 = expectedExtFaults_A20150057330_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20250129829", "392", 2⟩, ⟨"§ 30, stk. 2", "A20250129829", "551", 4⟩, ⟨"§ 30, stk. 2", "A20250129829", "551", 5⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20260028529", "40", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20250063229
