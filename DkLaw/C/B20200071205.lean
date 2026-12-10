import DkLaw.Basic
import DkLaw.D.A20230109129

namespace DkLaw.C.B20200071205
open DkLaw

def extRefs_A20230109129_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230109129", "9", 0⟩, ⟨"§ 2, stk. 1", "A20230109129", "11", 1⟩, ⟨"§ 2, stk. 5", "A20230109129", "60 c", 0⟩, ⟨"§ 3, stk. 2", "A20230109129", "39 a", 0⟩, ⟨"§ 3, stk. 2", "A20230109129", "39", 0⟩, ⟨"§ 7, stk. 1", "A20230109129", "11", 0⟩, ⟨"§ 7, stk. 2", "A20230109129", "11", 0⟩, ⟨"§ 12", "A20230109129", "39", 0⟩, ⟨"§ 13, stk. 1", "A20230109129", "39", 0⟩, ⟨"§ 13, stk. 3", "A20230109129", "39 a", 0⟩, ⟨"§ 13, stk. 3", "A20230109129", "39", 0⟩, ⟨"§ 16", "A20230109129", "70", 0⟩, ⟨"§ 18, stk. 1", "A20230109129", "11", 0⟩, ⟨"§ 18, stk. 2", "A20230109129", "11", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20230109129", "39", 2⟩, ⟨"Indledning (hjemmel)", "A20230109129", "39 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230109129", "56", 0⟩, ⟨"Indledning (hjemmel)", "A20230109129", "58", 5⟩, ⟨"Indledning (hjemmel)", "A20230109129", "59", 2⟩, ⟨"Indledning (hjemmel)", "A20230109129", "102", 1⟩, ⟨"Indledning (hjemmel)", "A20230109129", "117", 1⟩]
def expectedExtFaults_A20230109129_0 : List ParaFault := []
theorem ext_verified_A20230109129_0 : checkExtParaRefsTo DkLaw.D.A20230109129.law extRefs_A20230109129_0 = expectedExtFaults_A20230109129_0 := by decide +kernel

end DkLaw.C.B20200071205
