import DkLaw.Basic
import DkLaw.D.A20240103629
import DkLaw.D.A20250125329

namespace DkLaw.C.B20250134605
open DkLaw

def extRefs_A20240103629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103629", "14 c", 1⟩, ⟨"Indledning (hjemmel)", "A20240103629", "14 c", 2⟩]
def expectedExtFaults_A20240103629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240103629 § 14 c", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240103629 § 14 c", "missing_para"⟩]
theorem ext_verified_A20240103629_0 : checkExtParaRefsTo DkLaw.D.A20240103629.law extRefs_A20240103629_0 = expectedExtFaults_A20240103629_0 := by decide +kernel

def extRefs_A20250125329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250125329", "2 b", 0⟩]
def expectedExtFaults_A20250125329_0 : List ParaFault := []
theorem ext_verified_A20250125329_0 : checkExtParaRefsTo DkLaw.D.A20250125329.law extRefs_A20250125329_0 = expectedExtFaults_A20250125329_0 := by decide +kernel

end DkLaw.C.B20250134605
