import DkLaw.Basic
import DkLaw.D.A20230146129

namespace DkLaw.C.B20250054305
open DkLaw

def extRefs_A20230146129_0 : List ExtParaRef := [⟨"§ 3", "A20230146129", "28", 1⟩, ⟨"§ 3", "A20230146129", "28", 3⟩, ⟨"§ 13, stk. 1", "A20230146129", "28", 1⟩, ⟨"§ 13, stk. 1", "A20230146129", "28", 3⟩, ⟨"§ 14, stk. 1", "A20230146129", "28", 1⟩, ⟨"§ 14, stk. 1", "A20230146129", "28", 3⟩, ⟨"§ 15, stk. 1", "A20230146129", "28", 1⟩, ⟨"§ 15, stk. 1", "A20230146129", "28", 3⟩, ⟨"§ 15, stk. 2", "A20230146129", "28", 1⟩, ⟨"§ 15, stk. 2", "A20230146129", "28", 3⟩, ⟨"Indledning (hjemmel)", "A20230146129", "25", 1⟩, ⟨"Indledning (hjemmel)", "A20230146129", "26", 1⟩, ⟨"Indledning (hjemmel)", "A20230146129", "26", 5⟩, ⟨"Indledning (hjemmel)", "A20230146129", "34", 1⟩, ⟨"Indledning (hjemmel)", "A20230146129", "38", 2⟩]
def expectedExtFaults_A20230146129_0 : List ParaFault := []
theorem ext_verified_A20230146129_0 : checkExtParaRefsTo DkLaw.D.A20230146129.law extRefs_A20230146129_0 = expectedExtFaults_A20230146129_0 := by decide +kernel

end DkLaw.C.B20250054305
