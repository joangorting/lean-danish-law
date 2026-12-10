import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.A20250129829
import DkLaw.D.A20250175830

namespace DkLaw.C.B20260120905
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240100829", "13", 0⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2, stk. 5", "A20250129829", "29", 3⟩, ⟨"§ 2, stk. 5", "A20250129829", "30", 0⟩, ⟨"§ 2, stk. 5", "A20250129829", "31", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20250175830_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250175830", "5", 0⟩]
def expectedExtFaults_A20250175830_0 : List ParaFault := []
theorem ext_verified_A20250175830_0 : checkExtParaRefsTo DkLaw.D.A20250175830.law extRefs_A20250175830_0 = expectedExtFaults_A20250175830_0 := by decide +kernel

end DkLaw.C.B20260120905
