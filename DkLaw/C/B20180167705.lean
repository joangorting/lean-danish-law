import DkLaw.Basic
import DkLaw.D.A19930076929

namespace DkLaw.C.B20180167705
open DkLaw

def extRefs_A19930076929_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A19930076929", "10", 0⟩, ⟨"§ 5", "A19930076929", "10", 1⟩, ⟨"Indledning (hjemmel)", "A19930076929", "6", 3⟩, ⟨"Indledning (hjemmel)", "A19930076929", "6", 4⟩, ⟨"Indledning (hjemmel)", "A19930076929", "10", 1⟩, ⟨"Indledning (hjemmel)", "A19930076929", "10", 5⟩, ⟨"Indledning (hjemmel)", "A19930076929", "12", 1⟩, ⟨"Indledning (hjemmel)", "A19930076929", "13", 0⟩]
def expectedExtFaults_A19930076929_0 : List ParaFault := []
theorem ext_verified_A19930076929_0 : checkExtParaRefsTo DkLaw.D.A19930076929.law extRefs_A19930076929_0 = expectedExtFaults_A19930076929_0 := by decide +kernel

end DkLaw.C.B20180167705
