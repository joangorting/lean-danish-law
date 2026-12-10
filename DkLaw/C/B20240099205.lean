import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.A20250128629
import DkLaw.D.A20260054429

namespace DkLaw.C.B20240099205
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103129", "68", 2⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250128629", "50 a", 2⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250128629 § 50 a", "missing_para"⟩]
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260054429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260054429", "90", 2⟩]
def expectedExtFaults_A20260054429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260054429 § 90, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20260054429_0 : checkExtParaRefsTo DkLaw.D.A20260054429.law extRefs_A20260054429_0 = expectedExtFaults_A20260054429_0 := by decide +kernel

end DkLaw.C.B20240099205
