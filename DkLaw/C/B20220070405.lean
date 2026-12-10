import DkLaw.Basic
import DkLaw.D.A20240006229
import DkLaw.D.A20240006429
import DkLaw.D.B20180094005

namespace DkLaw.C.B20220070405
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240006229", "34 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240006229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20240006229", "70", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

def extRefs_A20240006429_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240006429", "3", 3⟩, ⟨"§ 3", "A20240006429", "3", 0⟩]
def expectedExtFaults_A20240006429_0 : List ParaFault := []
theorem ext_verified_A20240006429_0 : checkExtParaRefsTo DkLaw.D.A20240006429.law extRefs_A20240006429_0 = expectedExtFaults_A20240006429_0 := by decide +kernel

def extRefs_B20180094005_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "B20180094005", "3", 0⟩]
def expectedExtFaults_B20180094005_0 : List ParaFault := []
theorem ext_verified_B20180094005_0 : checkExtParaRefsTo DkLaw.D.B20180094005.law extRefs_B20180094005_0 = expectedExtFaults_B20180094005_0 := by decide +kernel

end DkLaw.C.B20220070405
