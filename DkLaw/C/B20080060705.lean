import DkLaw.Basic
import DkLaw.D.A20050053730
import DkLaw.D.A20260001329

namespace DkLaw.C.B20080060705
open DkLaw

def extRefs_A20050053730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20050053730", "35 a", 0⟩]
def expectedExtFaults_A20050053730_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20050053730 § 35 a", "missing_para"⟩]
theorem ext_verified_A20050053730_0 : checkExtParaRefsTo DkLaw.D.A20050053730.law extRefs_A20050053730_0 = expectedExtFaults_A20050053730_0 := by decide +kernel

def extRefs_A20260001329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260001329", "62 d", 0⟩]
def expectedExtFaults_A20260001329_0 : List ParaFault := []
theorem ext_verified_A20260001329_0 : checkExtParaRefsTo DkLaw.D.A20260001329.law extRefs_A20260001329_0 = expectedExtFaults_A20260001329_0 := by decide +kernel

end DkLaw.C.B20080060705
