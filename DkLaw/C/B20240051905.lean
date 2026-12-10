import DkLaw.Basic
import DkLaw.D.A20250020629
import DkLaw.D.A20260040229

namespace DkLaw.C.B20240051905
open DkLaw

def extRefs_A20250020629_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20250020629", "19", 0⟩, ⟨"§ 7, stk. 3", "A20250020629", "15 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250020629", "16", 5⟩, ⟨"Indledning (hjemmel)", "A20250020629", "54", 2⟩]
def expectedExtFaults_A20250020629_0 : List ParaFault := []
theorem ext_verified_A20250020629_0 : checkExtParaRefsTo DkLaw.D.A20250020629.law extRefs_A20250020629_0 = expectedExtFaults_A20250020629_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 1", "A20260040229", "135", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20240051905
