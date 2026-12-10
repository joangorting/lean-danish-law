import DkLaw.Basic
import DkLaw.D.A20240108829
import DkLaw.D.A20240116129
import DkLaw.D.A20240116629

namespace DkLaw.C.B20260036705
open DkLaw

def extRefs_A20240108829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240108829", "5 a", 1⟩]
def expectedExtFaults_A20240108829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240108829 § 5 a", "missing_para"⟩]
theorem ext_verified_A20240108829_0 : checkExtParaRefsTo DkLaw.D.A20240108829.law extRefs_A20240108829_0 = expectedExtFaults_A20240108829_0 := by decide +kernel

def extRefs_A20240116129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240116129", "45 a", 1⟩]
def expectedExtFaults_A20240116129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240116129 § 45 a", "missing_para"⟩]
theorem ext_verified_A20240116129_0 : checkExtParaRefsTo DkLaw.D.A20240116129.law extRefs_A20240116129_0 = expectedExtFaults_A20240116129_0 := by decide +kernel

def extRefs_A20240116629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240116629", "33 b", 1⟩]
def expectedExtFaults_A20240116629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240116629 § 33 b", "missing_para"⟩]
theorem ext_verified_A20240116629_0 : checkExtParaRefsTo DkLaw.D.A20240116629.law extRefs_A20240116629_0 = expectedExtFaults_A20240116629_0 := by decide +kernel

end DkLaw.C.B20260036705
