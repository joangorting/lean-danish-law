import DkLaw.Basic
import DkLaw.D.A20120010129
import DkLaw.D.A20250000529
import DkLaw.D.A20250129829

namespace DkLaw.C.A20170039029
open DkLaw

def extRefs_A20120010129_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20120010129", "3", 0⟩]
def expectedExtFaults_A20120010129_0 : List ParaFault := []
theorem ext_verified_A20120010129_0 : checkExtParaRefsTo DkLaw.D.A20120010129.law extRefs_A20120010129_0 = expectedExtFaults_A20120010129_0 := by decide +kernel

def extRefs_A20250000529_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20250000529", "12", 0⟩]
def expectedExtFaults_A20250000529_0 : List ParaFault := []
theorem ext_verified_A20250000529_0 : checkExtParaRefsTo DkLaw.D.A20250000529.law extRefs_A20250000529_0 = expectedExtFaults_A20250000529_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20250129829", "49", 3⟩, ⟨"§ 6, stk. 3", "A20250129829", "49", 4⟩, ⟨"§ 6, stk. 3", "A20250129829", "49", 7⟩, ⟨"§ 6, stk. 3", "A20250129829", "49", 8⟩, ⟨"§ 6, stk. 3", "A20250129829", "50", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20170039029
