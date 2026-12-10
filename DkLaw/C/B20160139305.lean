import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260097629

namespace DkLaw.C.B20160139305
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20250033129", "117", 1⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20260097629", "24 c", 0⟩, ⟨"§ 6, stk. 3", "A20260097629", "23", 11⟩, ⟨"§ 6, stk. 3", "A20260097629", "24 a", 0⟩, ⟨"§ 6, stk. 3", "A20260097629", "25 p", 4⟩, ⟨"§ 16, stk. 4", "A20260097629", "23", 0⟩, ⟨"Indledning (hjemmel)", "A20260097629", "23", 12⟩, ⟨"Indledning (hjemmel)", "A20260097629", "23 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260097629", "32 a", 2⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20160139305
