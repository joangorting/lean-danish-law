import DkLaw.Basic
import DkLaw.D.A19830015030
import DkLaw.D.B20200015805

namespace DkLaw.C.B20240118205
open DkLaw

def extRefs_A19830015030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19830015030", "1", 5⟩]
def expectedExtFaults_A19830015030_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A19830015030 § 1, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A19830015030_0 : checkExtParaRefsTo DkLaw.D.A19830015030.law extRefs_A19830015030_0 = expectedExtFaults_A19830015030_0 := by decide +kernel

def extRefs_B20200015805_0 : List ExtParaRef := [⟨"§ 2", "B20200015805", "2", 1⟩, ⟨"§ 2", "B20200015805", "2", 2⟩]
def expectedExtFaults_B20200015805_0 : List ParaFault := []
theorem ext_verified_B20200015805_0 : checkExtParaRefsTo DkLaw.D.B20200015805.law extRefs_B20200015805_0 = expectedExtFaults_B20200015805_0 := by decide +kernel

end DkLaw.C.B20240118205
