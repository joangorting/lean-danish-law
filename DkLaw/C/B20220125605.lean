import DkLaw.Basic
import DkLaw.D.A20250033329
import DkLaw.D.A20260024629

namespace DkLaw.C.B20220125605
open DkLaw

def extRefs_A20250033329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250033329", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20250033329", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20250033329", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20250033329", "10", 0⟩]
def expectedExtFaults_A20250033329_0 : List ParaFault := []
theorem ext_verified_A20250033329_0 : checkExtParaRefsTo DkLaw.D.A20250033329.law extRefs_A20250033329_0 = expectedExtFaults_A20250033329_0 := by decide +kernel

def extRefs_A20260024629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260024629", "3", 0⟩]
def expectedExtFaults_A20260024629_0 : List ParaFault := []
theorem ext_verified_A20260024629_0 : checkExtParaRefsTo DkLaw.D.A20260024629.law extRefs_A20260024629_0 = expectedExtFaults_A20260024629_0 := by decide +kernel

end DkLaw.C.B20220125605
