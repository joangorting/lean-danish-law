import DkLaw.Basic
import DkLaw.D.A20230146129

namespace DkLaw.C.B20190125505
open DkLaw

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20230146129", "10", 0⟩, ⟨"§ 1, stk. 4", "A20230146129", "10", 0⟩, ⟨"§ 2", "A20230146129", "13", 2⟩, ⟨"§ 2", "A20230146129", "5", 0⟩, ⟨"§ 4", "A20230146129", "10", 0⟩, ⟨"§ 4", "A20230146129", "17", 0⟩, ⟨"§ 8, stk. 9", "A20230146129", "32 a", 2⟩, ⟨"§ 10, stk. 4", "A20230146129", "10", 0⟩, ⟨"§ 10, stk. 4", "A20230146129", "17", 0⟩, ⟨"§ 11, stk. 2", "A20230146129", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20230146129", "26", 5⟩, ⟨"Indledning (hjemmel)", "A20230146129", "34 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230146129", "34 b", 1⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

end DkLaw.C.B20190125505
