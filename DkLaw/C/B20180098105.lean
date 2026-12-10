import DkLaw.Basic
import DkLaw.D.A20240039629
import DkLaw.D.A20240100829

namespace DkLaw.C.B20180098105
open DkLaw

def extRefs_A20240039629_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20240039629", "5", 1⟩, ⟨"§ 7, stk. 3", "A20240039629", "6", 1⟩]
def expectedExtFaults_A20240039629_0 : List ParaFault := []
theorem ext_verified_A20240039629_0 : checkExtParaRefsTo DkLaw.D.A20240039629.law extRefs_A20240039629_0 = expectedExtFaults_A20240039629_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 2", "A20240100829", "70 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240100829", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20240100829", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240100829", "70 b", 4⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20180098105
