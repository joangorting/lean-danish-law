import DkLaw.Basic
import DkLaw.D.A20240102129
import DkLaw.D.A20260095329

namespace DkLaw.C.B20260083805
open DkLaw

def extRefs_A20240102129_0 : List ExtParaRef := [⟨"§ 3", "A20240102129", "7 a", 2⟩, ⟨"§ 3", "A20240102129", "7 a", 3⟩, ⟨"§ 3", "A20240102129", "7 a", 4⟩, ⟨"§ 3", "A20240102129", "7 a", 5⟩, ⟨"§ 3", "A20240102129", "14 a", 0⟩, ⟨"§ 3", "A20240102129", "7", 1⟩, ⟨"§ 5", "A20240102129", "7", 1⟩, ⟨"§ 6, stk. 2", "A20240102129", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20240102129", "7 a", 6⟩]
def expectedExtFaults_A20240102129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240102129 § 7 a, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20240102129_0 : checkExtParaRefsTo DkLaw.D.A20240102129.law extRefs_A20240102129_0 = expectedExtFaults_A20240102129_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 3", "A20260095329", "17 a", 1⟩, ⟨"§ 3", "A20260095329", "17 a", 2⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20260083805
