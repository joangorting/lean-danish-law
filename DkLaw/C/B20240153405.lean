import DkLaw.Basic
import DkLaw.D.A20250001729
import DkLaw.D.A20260097629

namespace DkLaw.C.B20240153405
open DkLaw

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250001729", "4 d", 6⟩, ⟨"Indledning (hjemmel)", "A20250001729", "14 a", 2⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := []
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260097629", "23 c", 6⟩, ⟨"Indledning (hjemmel)", "A20260097629", "32 a", 2⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260097629 § 23 c, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20240153405
