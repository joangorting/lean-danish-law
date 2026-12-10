import DkLaw.Basic
import DkLaw.D.A20250033129
import DkLaw.D.A20260046429
import DkLaw.D.A20260046829

namespace DkLaw.C.B20250061405
open DkLaw

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 10, stk. 2", "A20250033129", "179", 1⟩, ⟨"§ 10, stk. 4", "A20250033129", "344", 2⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 2", "A20260046429", "45", 0⟩, ⟨"§ 2", "A20260046429", "47", 0⟩, ⟨"§ 20, stk. 1", "A20260046429", "24", 0⟩, ⟨"§ 20, stk. 2", "A20260046429", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20260046429", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20260046429", "255", 1⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 2", "A20260046829", "3", 1⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20250061405
