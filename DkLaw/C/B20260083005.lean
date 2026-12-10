import DkLaw.Basic
import DkLaw.D.A19530016930
import DkLaw.D.A19840013130

namespace DkLaw.C.B20260083005
open DkLaw

def extRefs_A19530016930_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A19530016930", "47", 1⟩]
def expectedExtFaults_A19530016930_0 : List ParaFault := []
theorem ext_verified_A19530016930_0 : checkExtParaRefsTo DkLaw.D.A19530016930.law extRefs_A19530016930_0 = expectedExtFaults_A19530016930_0 := by decide +kernel

def extRefs_A19840013130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19840013130", "2", 2⟩, ⟨"Indledning (hjemmel)", "A19840013130", "3", 0⟩]
def expectedExtFaults_A19840013130_0 : List ParaFault := []
theorem ext_verified_A19840013130_0 : checkExtParaRefsTo DkLaw.D.A19840013130.law extRefs_A19840013130_0 = expectedExtFaults_A19840013130_0 := by decide +kernel

end DkLaw.C.B20260083005
