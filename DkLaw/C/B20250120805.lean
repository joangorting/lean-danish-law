import DkLaw.Basic
import DkLaw.D.A20250103129
import DkLaw.D.A20260001329
import DkLaw.D.A20260005629

namespace DkLaw.C.B20250120805
open DkLaw

def extRefs_A20250103129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250103129", "14 m", 3⟩]
def expectedExtFaults_A20250103129_0 : List ParaFault := []
theorem ext_verified_A20250103129_0 : checkExtParaRefsTo DkLaw.D.A20250103129.law extRefs_A20250103129_0 = expectedExtFaults_A20250103129_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"§ 23", "A20260001329", "24", 1⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

def extRefs_A20260005629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260005629", "32", 1⟩, ⟨"§ 4, stk. 2", "A20260005629", "32", 1⟩, ⟨"§ 10, stk. 2", "A20260005629", "32", 1⟩, ⟨"§ 15, stk. 2", "A20260005629", "78", 1⟩]
def expectedExtFaults_A20260005629_0 : List ParaFault := []
theorem ext_verified_A20260005629_0 : checkExtParaRefsTo DkLaw.D.A20260005629.law extRefs_A20260005629_0 = expectedExtFaults_A20260005629_0 := by decide +kernel

end DkLaw.C.B20250120805
