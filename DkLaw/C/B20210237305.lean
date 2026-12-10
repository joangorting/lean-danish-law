import DkLaw.Basic
import DkLaw.D.A20250122829
import DkLaw.D.B20210237205

namespace DkLaw.C.B20210237305
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250122829", "11", 0⟩, ⟨"§ 1, stk. 1", "A20250122829", "35 b", 4⟩, ⟨"§ 1, stk. 1", "A20250122829", "4 a", 3⟩, ⟨"§ 1, stk. 1", "A20250122829", "6 a", 1⟩, ⟨"§ 1, stk. 1", "A20250122829", "6 a", 2⟩, ⟨"§ 3, stk. 2", "A20250122829", "35 a", 4⟩, ⟨"§ 4, stk. 2", "A20250122829", "13", 1⟩, ⟨"§ 4, stk. 2", "A20250122829", "13", 2⟩, ⟨"§ 4, stk. 3", "A20250122829", "44", 3⟩, ⟨"§ 9, stk. 1", "A20250122829", "44", 4⟩, ⟨"§ 9, stk. 2", "A20250122829", "7", 1⟩, ⟨"§ 9, stk. 2", "A20250122829", "44", 5⟩, ⟨"§ 12, stk. 3", "A20250122829", "45", 1⟩, ⟨"§ 12, stk. 4", "A20250122829", "6", 1⟩, ⟨"§ 12, stk. 4", "A20250122829", "45", 1⟩, ⟨"§ 13, stk. 2", "A20250122829", "48", 2⟩, ⟨"Indledning (hjemmel)", "A20250122829", "13", 4⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_B20210237205_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "B20210237205", "14", 1⟩]
def expectedExtFaults_B20210237205_0 : List ParaFault := []
theorem ext_verified_B20210237205_0 : checkExtParaRefsTo DkLaw.D.B20210237205.law extRefs_B20210237205_0 = expectedExtFaults_B20210237205_0 := by decide +kernel

end DkLaw.C.B20210237305
