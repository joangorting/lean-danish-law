import DkLaw.Basic
import DkLaw.D.A20230146129

namespace DkLaw.C.B20190080505
open DkLaw

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 3", "A20230146129", "10", 0⟩, ⟨"§ 3", "A20230146129", "17", 0⟩, ⟨"§ 3", "A20230146129", "16", 9⟩, ⟨"§ 4", "A20230146129", "16", 0⟩, ⟨"§ 9, stk. 5", "A20230146129", "28 a", 0⟩, ⟨"§ 12, stk. 1", "A20230146129", "15 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230146129", "16", 8⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

end DkLaw.C.B20190080505
