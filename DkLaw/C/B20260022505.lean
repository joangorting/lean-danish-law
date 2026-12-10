import DkLaw.Basic
import DkLaw.D.A20130021329

namespace DkLaw.C.B20260022505
open DkLaw

def extRefs_A20130021329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20130021329", "60 a", 1⟩, ⟨"§ 1, stk. 1", "A20130021329", "60 b", 1⟩, ⟨"§ 1, stk. 1", "A20130021329", "60 b", 2⟩, ⟨"Indledning (hjemmel)", "A20130021329", "60 a", 1⟩, ⟨"Indledning (hjemmel)", "A20130021329", "60 b", 1⟩, ⟨"Indledning (hjemmel)", "A20130021329", "60 b", 2⟩]
def expectedExtFaults_A20130021329_0 : List ParaFault := []
theorem ext_verified_A20130021329_0 : checkExtParaRefsTo DkLaw.D.A20130021329.law extRefs_A20130021329_0 = expectedExtFaults_A20130021329_0 := by decide +kernel

end DkLaw.C.B20260022505
