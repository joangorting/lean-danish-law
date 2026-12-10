import DkLaw.Basic
import DkLaw.D.A20240100829
import DkLaw.D.B20250136105

namespace DkLaw.C.B20210180105
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240100829", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20240100829", "22", 4⟩, ⟨"Indledning (hjemmel)", "A20240100829", "25", 3⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_B20250136105_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20250136105", "12", 1⟩, ⟨"§ 2, stk. 1", "B20250136105", "12", 2⟩]
def expectedExtFaults_B20250136105_0 : List ParaFault := []
theorem ext_verified_B20250136105_0 : checkExtParaRefsTo DkLaw.D.B20250136105.law extRefs_B20250136105_0 = expectedExtFaults_B20250136105_0 := by decide +kernel

end DkLaw.C.B20210180105
