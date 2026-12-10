import DkLaw.Basic
import DkLaw.D.A20250103829
import DkLaw.D.A20250122129

namespace DkLaw.C.B20190109605
open DkLaw

def extRefs_A20250103829_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250103829", "80", 0⟩]
def expectedExtFaults_A20250103829_0 : List ParaFault := []
theorem ext_verified_A20250103829_0 : checkExtParaRefsTo DkLaw.D.A20250103829.law extRefs_A20250103829_0 = expectedExtFaults_A20250103829_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20250122129", "58 a", 2⟩, ⟨"§ 4, stk. 3", "A20250122129", "32", 1⟩, ⟨"§ 5, stk. 3", "A20250122129", "50", 1⟩, ⟨"§ 17, stk. 2", "A20250122129", "56", 0⟩, ⟨"§ 17, stk. 2", "A20250122129", "58", 0⟩, ⟨"§ 33, stk. 1", "A20250122129", "30", 0⟩, ⟨"§ 33, stk. 1", "A20250122129", "31", 0⟩, ⟨"§ 34", "A20250122129", "77", 2⟩, ⟨"Indledning (hjemmel)", "A20250122129", "45", 6⟩, ⟨"Indledning (hjemmel)", "A20250122129", "55", 5⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

end DkLaw.C.B20190109605
