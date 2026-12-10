import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20260116205
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20230109129", "58", 0⟩, ⟨"§ 4, stk. 2", "A20230109129", "59", 0⟩, ⟨"§ 4, stk. 2", "A20230109129", "11", 0⟩, ⟨"§ 5, stk. 1", "A20230109129", "58", 0⟩, ⟨"§ 5, stk. 1", "A20230109129", "59", 0⟩, ⟨"§ 5, stk. 1", "A20230109129", "11", 0⟩, ⟨"§ 17, stk. 2", "A20230109129", "58", 0⟩, ⟨"§ 17, stk. 2", "A20230109129", "59", 0⟩, ⟨"§ 17, stk. 2", "A20230109129", "11", 0⟩, ⟨"§ 26, stk. 2", "A20230109129", "119", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "66", 3⟩, ⟨"Indledning (hjemmel)", "A20230109129", "66", 4⟩, ⟨"Indledning (hjemmel)", "A20230109129", "117", 1⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20260116205
