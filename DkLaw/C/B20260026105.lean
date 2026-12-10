import DkLaw.Basic
import DkLaw.D.A20230146129

namespace DkLaw.C.B20260026105
open DkLaw

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20230146129", "24 a", 1⟩, ⟨"§ 4, stk. 1", "A20230146129", "24 a", 2⟩, ⟨"§ 4, stk. 1", "A20230146129", "24 a", 3⟩, ⟨"§ 4, stk. 1", "A20230146129", "24 e", 1⟩, ⟨"§ 4, stk. 1", "A20230146129", "24 e", 2⟩, ⟨"§ 4, stk. 1", "A20230146129", "24 f", 0⟩, ⟨"§ 6, stk. 1", "A20230146129", "23 x", 1⟩, ⟨"Indledning (hjemmel)", "A20230146129", "23 x", 1⟩, ⟨"Indledning (hjemmel)", "A20230146129", "23 y", 3⟩, ⟨"Indledning (hjemmel)", "A20230146129", "24 e", 6⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

end DkLaw.C.B20260026105
