import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.B20190150005
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1", "A20250129429", "236", 1⟩, ⟨"§ 2, stk. 1", "A20250129429", "236", 1⟩, ⟨"§ 3", "A20250129429", "236", 1⟩, ⟨"§ 4", "A20250129429", "236", 1⟩, ⟨"§ 5", "A20250129429", "236", 1⟩, ⟨"§ 15, stk. 1", "A20250129429", "236", 1⟩, ⟨"§ 16", "A20250129429", "236", 1⟩, ⟨"§ 16", "A20250129429", "15", 0⟩, ⟨"§ 18, stk. 1", "A20250129429", "236", 1⟩, ⟨"§ 18, stk. 3", "A20250129429", "236", 11⟩, ⟨"§ 19, stk. 1", "A20250129429", "236", 1⟩, ⟨"§ 19, stk. 1", "A20250129429", "236", 11⟩, ⟨"§ 19, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 19, stk. 2", "A20250129429", "152 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250129429", "236", 12⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 20, stk. 3", "A20250129829", "109", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20190150005
