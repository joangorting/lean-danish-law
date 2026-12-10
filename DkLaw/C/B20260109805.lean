import DkLaw.Basic
import DkLaw.D.A20160019329
import DkLaw.D.A20250068129
import DkLaw.D.A20250129829

namespace DkLaw.C.B20260109805
open DkLaw

def extRefs_A20160019329_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20160019329", "38 a", 0⟩]
def expectedExtFaults_A20160019329_0 : List ParaFault := []
theorem ext_verified_A20160019329_0 : checkExtParaRefsTo DkLaw.D.A20160019329.law extRefs_A20160019329_0 = expectedExtFaults_A20160019329_0 := by decide +kernel

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20250068129", "79", 0⟩, ⟨"Indledning (hjemmel)", "A20250068129", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20250068129", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20250068129", "80", 0⟩, ⟨"Indledning (hjemmel)", "A20250068129", "81", 2⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20250129829", "786", 4⟩, ⟨"§ 11, stk. 1", "A20250129829", "791 a", 5⟩, ⟨"§ 11, stk. 1", "A20250129829", "791 a", 6⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20260109805
