import DkLaw.Basic
import DkLaw.D.A20170041030
import DkLaw.D.A20260098229

namespace DkLaw.C.B20240085105
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20170041030", "16", 4⟩, ⟨"§ 11, stk. 2", "A20170041030", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20170041030", "51", 1⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260098229", "66 b", 1⟩, ⟨"§ 11, stk. 2", "A20260098229", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "66 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "14", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20240085105
