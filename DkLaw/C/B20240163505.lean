import DkLaw.Basic
import DkLaw.D.A20120100429
import DkLaw.D.A20210173629

namespace DkLaw.C.B20240163505
open DkLaw

def extRefs_A20120100429_0 : List ExtParaRef := [⟨"§ 1", "A20120100429", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20120100429", "1", 3⟩]
def expectedExtFaults_A20120100429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20120100429 § 1, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20120100429_0 : checkExtParaRefsTo DkLaw.D.A20120100429.law extRefs_A20120100429_0 = expectedExtFaults_A20120100429_0 := by decide +kernel

def extRefs_A20210173629_0 : List ExtParaRef := [⟨"§ 1", "A20210173629", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20210173629", "6", 9⟩]
def expectedExtFaults_A20210173629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20210173629 § 6, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20210173629_0 : checkExtParaRefsTo DkLaw.D.A20210173629.law extRefs_A20210173629_0 = expectedExtFaults_A20210173629_0 := by decide +kernel

end DkLaw.C.B20240163505
