import DkLaw.Basic
import DkLaw.D.A20160061830

namespace DkLaw.C.B20170101805
open DkLaw

def extRefs_A20160061830_0 : List ExtParaRef := [⟨"§ 11, stk. 2", "A20160061830", "5", 3⟩, ⟨"§ 11, stk. 3", "A20160061830", "5", 1⟩, ⟨"§ 11, stk. 3", "A20160061830", "5", 2⟩, ⟨"§ 16, stk. 2", "A20160061830", "17", 0⟩, ⟨"§ 18", "A20160061830", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20160061830", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20160061830", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20160061830", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20160061830", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20160061830", "30", 0⟩]
def expectedExtFaults_A20160061830_0 : List ParaFault := []
theorem ext_verified_A20160061830_0 : checkExtParaRefsTo DkLaw.D.A20160061830.law extRefs_A20160061830_0 = expectedExtFaults_A20160061830_0 := by decide +kernel

end DkLaw.C.B20170101805
