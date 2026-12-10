import DkLaw.Basic
import DkLaw.D.A20210168929
import DkLaw.D.A20240039129

namespace DkLaw.C.B20260087105
open DkLaw

def extRefs_A20210168929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210168929", "1", 1⟩, ⟨"Indledning (hjemmel)", "A20210168929", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20210168929", "1", 3⟩, ⟨"Indledning (hjemmel)", "A20210168929", "1", 5⟩, ⟨"Indledning (hjemmel)", "A20210168929", "1", 6⟩]
def expectedExtFaults_A20210168929_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20210168929 § 1, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20210168929_0 : checkExtParaRefsTo DkLaw.D.A20210168929.law extRefs_A20210168929_0 = expectedExtFaults_A20210168929_0 := by decide +kernel

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 64", "A20240039129", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20240039129", "8 c", 0⟩, ⟨"Indledning (hjemmel)", "A20240039129", "34", 1⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240039129 § 8 c", "missing_para"⟩]
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

end DkLaw.C.B20260087105
