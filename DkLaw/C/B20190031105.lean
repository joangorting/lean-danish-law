import DkLaw.Basic
import DkLaw.D.A20250020629
import DkLaw.D.A20250103129
import DkLaw.D.A20260001329

namespace DkLaw.C.B20190031105
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250020629", "1 a", 1⟩, ⟨"§ 5", "A20250020629", "24 a", 0⟩, ⟨"§ 5", "A20250020629", "24 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250020629", "1", 4⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250103129", "28", 1⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := []
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260001329", "42", 1⟩, ⟨"§ 1, stk. 1", "A20260001329", "60", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20190031105
