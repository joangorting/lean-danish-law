import DkLaw.Basic
import DkLaw.D.A20050008829
import DkLaw.D.A20250125429
import DkLaw.D.A20260020729

namespace DkLaw.C.B20250081705
open DkLaw

def extRefs_A20050008829_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20050008829", "5", 2⟩, ⟨"§ 7, stk. 3", "A20050008829", "5", 2⟩]
def expectedExtFaults_A20050008829_0 : List ParaFault := []
theorem ext_verified_A20050008829_0 : checkExtParaRefsTo DkLaw.D.A20050008829.law extRefs_A20050008829_0 = expectedExtFaults_A20050008829_0 := by decide +kernel

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250125429", "11 a", 3⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260020729", "91", 2⟩, ⟨"§ 7, stk. 2", "A20260020729", "100", 2⟩, ⟨"§ 7, stk. 4", "A20260020729", "91", 2⟩, ⟨"§ 9", "A20260020729", "20", 0⟩, ⟨"§ 9", "A20260020729", "30 a", 0⟩, ⟨"§ 9", "A20260020729", "80 c", 0⟩, ⟨"§ 9", "A20260020729", "80 d", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "32", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "177", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "179", 13⟩, ⟨"Indledning (hjemmel)", "A20260020729", "179 a", 4⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20250081705
