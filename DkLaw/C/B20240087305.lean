import DkLaw.Basic
import DkLaw.D.A20170041030
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.B20240087305
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 11, stk. 5", "A20170041030", "27", 0⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "79 a", 1⟩, ⟨"§ 1, stk. 1", "A20250129429", "79 b", 1⟩, ⟨"§ 1, stk. 2", "A20250129429", "79 b", 1⟩, ⟨"§ 2", "A20250129429", "79 a", 1⟩, ⟨"§ 2", "A20250129429", "79 b", 1⟩, ⟨"§ 3", "A20250129429", "79 a", 1⟩, ⟨"§ 3", "A20250129429", "79 b", 1⟩, ⟨"§ 7, stk. 5", "A20250129429", "79 b", 0⟩, ⟨"§ 11, stk. 1", "A20250129429", "79 a", 8⟩, ⟨"§ 11, stk. 2", "A20250129429", "79 b", 8⟩, ⟨"§ 11, stk. 2", "A20250129429", "79 b", 1⟩, ⟨"§ 12, stk. 1", "A20250129429", "79 a", 8⟩, ⟨"§ 12, stk. 1", "A20250129429", "79 b", 8⟩, ⟨"§ 12, stk. 2", "A20250129429", "79 a", 1⟩, ⟨"§ 12, stk. 2", "A20250129429", "79 b", 1⟩, ⟨"§ 13, stk. 1", "A20250129429", "79 a", 9⟩, ⟨"§ 13, stk. 1", "A20250129429", "79 b", 9⟩, ⟨"§ 13, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 13, stk. 2", "A20250129429", "152 c", 0⟩, ⟨"§ 13, stk. 2", "A20250129429", "79 a", 9⟩, ⟨"§ 13, stk. 2", "A20250129429", "79 b", 9⟩, ⟨"§ 14, stk. 1", "A20250129429", "79 a", 4⟩, ⟨"§ 14, stk. 1", "A20250129429", "79 b", 4⟩, ⟨"§ 14, stk. 1", "A20250129429", "79 a", 1⟩, ⟨"§ 14, stk. 1", "A20250129429", "79 b", 1⟩, ⟨"§ 14, stk. 2", "A20250129429", "79 a", 1⟩, ⟨"§ 14, stk. 2", "A20250129429", "79 b", 1⟩, ⟨"§ 14, stk. 3", "A20250129429", "79 a", 1⟩, ⟨"§ 14, stk. 3", "A20250129429", "79 b", 1⟩, ⟨"§ 15, stk. 1", "A20250129429", "79 a", 1⟩, ⟨"§ 15, stk. 1", "A20250129429", "79 b", 1⟩, ⟨"§ 16, stk. 1", "A20250129429", "79 a", 1⟩, ⟨"§ 16, stk. 1", "A20250129429", "79 b", 1⟩, ⟨"§ 18, stk. 1", "A20250129429", "79 a", 1⟩, ⟨"§ 18, stk. 1", "A20250129429", "79 b", 1⟩, ⟨"§ 19, stk. 1", "A20250129429", "79 a", 1⟩, ⟨"§ 19, stk. 1", "A20250129429", "79 b", 1⟩, ⟨"§ 23, stk. 2", "A20250129429", "79 a", 0⟩, ⟨"§ 23, stk. 2", "A20250129429", "79 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250129429", "79 a", 11⟩, ⟨"Indledning (hjemmel)", "A20250129429", "79 b", 11⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 21, stk. 2", "A20250129829", "109", 1⟩, ⟨"§ 21, stk. 3", "A20250129829", "109", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20240087305
