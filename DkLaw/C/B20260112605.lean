import DkLaw.Basic
import DkLaw.D.A20240116229
import DkLaw.D.A20250020629
import DkLaw.D.A20260040229

namespace DkLaw.C.B20260112605
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240116229", "164", 0⟩, ⟨"§ 3, stk. 1", "A20240116229", "159", 0⟩, ⟨"§ 4, stk. 1", "A20240116229", "164", 5⟩, ⟨"§ 8, stk. 1", "A20240116229", "159", 0⟩, ⟨"§ 9, stk. 1", "A20240116229", "159", 0⟩, ⟨"§ 9, stk. 2", "A20240116229", "159", 0⟩, ⟨"§ 9, stk. 3", "A20240116229", "159", 0⟩, ⟨"§ 9, stk. 3", "A20240116229", "164", 5⟩, ⟨"§ 10, stk. 1", "A20240116229", "159", 0⟩, ⟨"§ 10, stk. 2", "A20240116229", "159", 0⟩, ⟨"§ 11", "A20240116229", "159", 0⟩, ⟨"Indledning (hjemmel)", "A20240116229", "169", 2⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20250020629", "8 b", 0⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 16", "A20260040229", "135 a", 2⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20260112605
