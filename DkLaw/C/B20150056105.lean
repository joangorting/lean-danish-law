import DkLaw.Basic
import DkLaw.D.A20260079329
import DkLaw.D.A20260089629

namespace DkLaw.C.B20150056105
open DkLaw

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20260079329", "85 a", 9⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20260079329 § 85 a, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "160", 1⟩, ⟨"Indledning (hjemmel)", "A20260089629", "232", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20150056105
